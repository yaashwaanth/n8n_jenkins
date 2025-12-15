# Use official n8n image as base
FROM n8nio/n8n:latest

# Set environment variables
ENV N8N_BASIC_AUTH_ACTIVE=true \
    N8N_BASIC_AUTH_USER=admin@gmail.com \
    N8N_BASIC_AUTH_PASSWORD=admin123 \
    GENERIC_TIMEZONE=Asia/Kolkata

# Expose n8n port
EXPOSE 5678

# n8n data directory (for persistence)
VOLUME ["/home/node/.n8n"]

# Start n8n
CMD ["n8n"]
