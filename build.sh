#!/usr/bin/env bash
# exit on error
set -o errexit

# Installs dependencies from pyproject.toml
pip install .

# Collect static files for Admin, DRF, and Swagger UIs
python manage.py collectstatic --no-input

# Run migrations for all tenant schemas and the shared/public schema
python manage.py migrate_schemas --shared
# Note: depending on your specific django-tenants setup, you might just need:
# python manage.py migrate_schemas