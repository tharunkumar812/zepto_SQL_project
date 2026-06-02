
CREATE TABLE zepto (
    sku_id SERIAL PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp NUMERIC(8,2),
    discountPercent NUMERIC(5,2),
    availableQuantity INTEGER,
    discountedSellingPrice NUMERIC(8,2),
    weighInGms INTEGER,
    outOfStock BOOLEAN,
    quantity INTEGER
);



--data exploration---
SELECT COUNT(*) FROM zepto;


--SAMPLE DATA--
SELECT * FROM zepto
LIMIT 10;


--null values--
SELECT * FROM zepto
where name is null 
or
category is null
or 
mrp is null
or
discountPercent is null
or
discountedSellingPrice is null
or
weighInGms is null
or
availableQuantity is null
or
outOfStock is null
or
quantity is null;


--difeerent product categories--
SELECT DISTINCT category
FROM zepto
ORDER BY category;


--products in stock vs outofstock--
SELECT outOfStock,COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;


---products names present multiple times
SELECT name,COUNT(sku_id) as "number of skus"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id)>1
ORDER BY count(sku_id) DESC;



---data cleaning--


--PRODUCTS WITH PRICE=0--
SELECT * FROM zepto
WHERE mrp=0 OR discountedSellingPrice=0;


DELETE FROM zepto 
WHERE mrp=0;


--convert paise to rupees--
UPDATE zepto
SET mrp=mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;


SELECT mrp,discountedSellingPrice FROM zepto;


SELECT DISTINCT name mrp,discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;



--2
SELECT DISTINCT name,mrp
FROM zepto
WHERE outOfStock=True and mrp>300
ORDER BY mrp DESC;


--3
SELECT category, SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

--4
SELECT DISTINCT name,mrp,discountPercent
FROM zepto
WHERE mrp>500 AND discountPercent<10
ORDER BY mrp DESC,discountPercent DESC;


--5
SELECT category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
limit 5;

--6
SELECT DISTINCT name,  weighInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/ weighInGms,2) as price_per_gram
from zepto
where  weighInGms>=100
ORDER BY price_per_gram;


--7
SELECT DISTINCT name,weighInGms,
CASE WHEN weighInGms<1000 Then 'low'
      WHEN weighInGms<5000 then 'medium'
	  ELSE 'BULK'
	  END as weigh_category
FROM zepto;

SELECT category,
SUM(weighInGms*availableQuantity)  as total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;