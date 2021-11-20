From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dbt-core: init at 1.0.0
Date: Sat, 20 Nov 2021 19:20:10 +0000
Message-ID: <146767.rc753705509@nixpkgs.nixlore.dev>
In-Reply-To: <146767.patch.4e2ea650de8e@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev> <146767.patch.4e2ea650de8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767#discussion_r753705509
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt/default.nix b/pkgs/development/python-modules/dbt/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchPypi, buildPythonPackage, autopep8 }:
> +
> +buildPythonPackage rec {
> +  pname = "dbt";
> +  version = "0.19.0";
> +
> +  propagatedBuildInputs = [ autopep8 ];

This package should [depend](https://github.com/dbt-labs/dbt-core/blob/main/setup.py#L24-L26) on `dbt-core`, `dbt-postgres`, `dbt-redshift`, `dbt-snowflake` and `dbt-bigquery`. `dbt` is a meta-package nowadays.

The `setup.py` file also reflect that:

```text
    install_requires=[
        'dbt-core=={}'.format(package_version),
        'dbt-postgres=={}'.format(package_version),
        'dbt-redshift=={}'.format(package_version),
        'dbt-snowflake=={}'.format(package_version),
        'dbt-bigquery=={}'.format(package_version),
    ],
```
