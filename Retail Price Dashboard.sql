DROP DATABASE superstore_db;
CREATE DATABASE superstore_db;
USE superstore_db;

CREATE TABLE IF NOT EXISTS superstore_sales_dataset (
    Row_ID INT PRIMARY KEY,
    Order_ID VARCHAR(50),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(50),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    Postal_Code VARCHAR(20),
    Region VARCHAR(50),
    Product_ID VARCHAR(50),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(200),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2)
);

SHOW TABLES;
SELECT * FROM superstore_sales_dataset;

DROP TABLE superstore_sales_dataset;

SELECT * FROM superstore_sales_dataset LIMIT 10;

DESC superstore_sales_dataset;

SELECT COUNT(*) AS Total_Records
FROM superstore_sales_dataset;

SELECT Category, ROUND(AVG(Sales),2) AS Avg_Price FROM superstore_sales_dataset GROUP BY Category;

SELECT *
FROM superstore_sales_dataset
WHERE Sales = (
    SELECT MAX(Sales) 
    FROM superstore_sales_dataset
);

SELECT Category AS Department, COUNT(*) AS Total_Products 
FROM superstore_sales_dataset 
GROUP BY Category;


SELECT Category,
    SUM(Profit) AS Total_Profit
FROM superstore_sales_dataset
GROUP BY Category
ORDER BY Total_Profit DESC
LIMIT 1;

SELECT Category, SUM(Sales) AS Total_Sales 
FROM superstore_sales_dataset 
GROUP BY Category;

SELECT 
    YEAR(`Order Date`) AS Year,
    COUNT(*) AS Total_Products
FROM superstore_sales_dataset
GROUP BY Year
ORDER BY Year;

SELECT 
    ROUND(AVG(DATEDIFF(`Ship Date`, `Order Date`)), 2) AS Avg_Days
FROM superstore_sales_dataset;