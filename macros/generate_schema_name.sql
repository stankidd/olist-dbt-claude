{%- macro generate_schema_name(custom_schema_name, node) -%}

    {#- This repo is a single local DuckDB warehouse, so the custom schema -#}
    {#- name is used exactly as configured. Models with a +schema config -#}
    {#- land in olist_bronze / olist_silver / olist_gold; models without -#}
    {#- one fall back to the target schema (main). -#}

    {%- if custom_schema_name is none -%}

        {{ target.schema }}

    {%- else -%}

        {{ custom_schema_name | trim }}

    {%- endif -%}

{%- endmacro -%}
