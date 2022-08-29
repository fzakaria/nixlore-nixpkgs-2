From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 09:02:31 +0000
Message-ID: <186276.rc957065977@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957065977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,177 @@
> [...]
> +    export USER=$(whoami)
> +    export PGDATA=$PGX_HOME/data-${pgxPostgresMajor}/
> +    export NIX_PGLIBDIR=$PGX_HOME/${pgxPostgresMajor}/lib
> +
> +    echo "unix_socket_directories = '$(mktemp -d)'" > $PGDATA/postgresql.conf
> +    ${postgresql}/bin/pg_ctl start
> +    ${postgresql}/bin/createuser -h localhost --superuser --createdb $USER || true
> +    ${postgresql}/bin/pg_ctl stop

```suggestion
    pg_ctl start
    createuser -h localhost --superuser --createdb $USER || true
    pg_ctl stop
```
same for postgres
