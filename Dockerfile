# Use Python 3.11 slim image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Install the package in development mode (makes imports work)
RUN pip install --no-cache-dir -e .

# Create logs directory
RUN mkdir -p logs

# Set Python to unbuffered mode for better logging
ENV PYTHONUNBUFFERED=1

# Set PYTHONPATH to include current directory
ENV PYTHONPATH=/app

# Run the bot
CMD ["python", "main.py"]
