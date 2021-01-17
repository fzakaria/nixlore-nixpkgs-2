From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquibase: support PostgreSQL JDBC driver
Date: Sun, 17 Jan 2021 15:32:07 +0000
Message-ID: <109637.rc559197361@nixpkgs.nixlore.dev>
In-Reply-To: <109637.patch.0e4faa73d276@nixpkgs.nixlore.dev>
References: <109637@nixpkgs.nixlore.dev> <109637.patch.0e4faa73d276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109637#discussion_r559197361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -1,11 +1,14 @@
> [...]
>  assert mysqlSupport -> mysql_jdbc != null;
> +assert postgresqlSupport -> postgresql_jdbc != null;
>  
>  with stdenv.lib;
>  let
> -  extraJars = optional mysqlSupport mysql_jdbc;
> +  extraJars = optional mysqlSupport mysql_jdbc
> +    ++ optional postgresqlSupport postgresql_jdbc;

```suggestion
    ++ lib.optional postgresqlSupport postgresql_jdbc;
```
