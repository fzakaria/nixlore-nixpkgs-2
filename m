From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 29 Jun 2021 21:56:52 +0000
Message-ID: <128632.rc660991320@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.d7b66a7a010e@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.d7b66a7a010e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r660991320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -174,11 +210,14 @@ buildPythonPackage rec {
> [...]
> +   airflow db init
> +   airflow db reset -y
> +
> +   pytest tests/core/test_core.py
> +  '';
> +
> +  postInstall = ''
> +    cp -rv ${airflow-frontend}/static/dist $out/lib/python3.8/site-packages/airflow/www/static

```suggestion
    cp -rv ${airflow-frontend}/static/dist $out/lib/python${pythonEnv.pythonVersion}/site-packages/airflow/www/static
```
