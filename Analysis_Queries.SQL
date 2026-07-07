-- Revenue by Product

USE VIISHOP;
SELECT p.product_name ,
SUM(oi.quantity * p.price) as REVENUE
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON  oi.order_id = o.order_id
WHERE o.order_status ='DELIVERED'
GROUP BY p.product_name
ORDER BY REVENUE DESC;

-- Top Customers by Spend

SELECT c.name,
       SUM(p.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.name
ORDER BY total_spent DESC;

-- Best Selling Products

SELECT p.product_name,
       SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Cancelled Orders Count

SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'Cancelled';



