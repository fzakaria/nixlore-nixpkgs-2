From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 29 Jun 2021 21:57:37 +0000
Message-ID: <128632.rc660991647@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.d7b66a7a010e@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.d7b66a7a010e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r660991647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -3,163 +3,199 @@
> [...]
> +                         ["https://registry.yarnpkg.com/caniuse-lite/-/caniuse-lite-1.0.30001236.tgz#0a80de4cdf62e1770bb46a30d884fc8d633e3958"]
> +                         (builtins.readFile "${airflow-src}/airflow/www/yarn.lock"));
> +
> +  frontend-package-json = (builtins.fromJSON (builtins.readFile "${airflow-src}/airflow/www/package.json")) //
> +     {
> +        name = "airflow-frontend";
> +        inherit version;
> +     };

```suggestion
  frontend-package-json = (builtins.fromJSON (builtins.readFile "${airflow-src}/airflow/www/package.json")) // {
      name = "airflow-frontend";
      inherit version;
   };
```
