Sales Analysis 

1. Which countries generate the most revenue.

SELECT customers.country, SUM(Orders.order_amount) AS total_revenue
FROM orders 
JOIN customers 
  ON Orders.customer_id = customers.customer_id
GROUP BY customers.country
ORDER BY total_revenue DESC;
 
USA- 10194.29

2. Which customer spends the most amount.

SELECT customers.customer_name, SUM(Orders.order_amount) AS total_revenue
FROM orders 
JOIN customers 
  ON Orders.customer_id = customers.customer_id
GROUP BY customers.country
ORDER BY total_revenue DESC;

Bob Johnson-10194.29
Carol Lee-5681.44
Henry Clark-3615.9

3. Average Order value per customer.

SELECT c.customer_name, AVG(O.order_amount) AS avg_order_value
FROM orders o
JOIN customers c
  ON o.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY avg_order_value DESC;

Frank Wilson-447.13
Carol Lee-428.54
David Brown-343.82

4.Which Customers have no orders

SELECT customers.customer_name
FROM customers
LEFT JOIN Orders
ON customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;

Mia Robinson
Noah Adams
Olivia Chen