-- Агрегатная функция
SELECT order_id, customer_id, order_date,
LEAD(order_date) OVER(PARTITION BY customer_id
ORDER BY order_date
)
AS order_date
FROM OE.ORDERS