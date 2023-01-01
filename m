From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-scim2: init at 0.17.3
Date: Sun, 01 Jan 2023 12:58:24 +0000
Message-ID: <207947.rc1059749189@nixpkgs.nixlore.dev>
In-Reply-To: <207947.rc1059748650@nixpkgs.nixlore.dev>
References: <207947@nixpkgs.nixlore.dev> <207947.rc1059748650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207947#discussion_r1059749189
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scim2-filter-parser/default.nix b/pkgs/development/python-modules/scim2-filter-parser/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "scim2_filter_parser"
> +  ];
> +
> +  checkInputs = [
> +    unittestCheckHook
> +  ];

I don't see any tests in the sdist:

```
❯ atool -x scim2-filter-parser-0.4.0.tar.gz
scim2-filter-parser-0.4.0/LICENSE.txt
scim2-filter-parser-0.4.0/README.rst
scim2-filter-parser-0.4.0/pyproject.toml
scim2-filter-parser-0.4.0/src/scim2_filter_parser/__init__.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/ast.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/attr_paths.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/lexer.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/parser.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/queries/__init__.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/queries/sql.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/transpilers/__init__.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/transpilers/django_q_object.py
scim2-filter-parser-0.4.0/src/scim2_filter_parser/transpilers/sql.py
scim2-filter-parser-0.4.0/setup.py
scim2-filter-parser-0.4.0/PKG-INFO
scim2-filter-parser-0.4.0.tar.gz: extracted to `scim2-filter-parser-0.4.0'
