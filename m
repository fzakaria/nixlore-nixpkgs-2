From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 13 Feb 2023 10:32:00 +0000
Message-ID: <186276.rc1104270782@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1104270782
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,161 @@
> [...]
> +  maybeLeaveBuildAndTestSubdir = lib.optionalString (buildAndTestSubdir != null) "popd";
> +
> +  pgxPostgresMajor = lib.versions.major postgresql.version;
> +  preBuildAndTest = ''
> +    export PGX_HOME=$(mktemp -d)
> +    export PGDATA="$PGX_HOME/data-${pgxPostgresMajor}/"
> +    cargo-pgx pgx init "--pg${pgxPostgresMajor}" ${postgresql}/bin/pg_config
> +    echo "unix_socket_directories = '$(mktemp -d)'" > "$PGDATA/postgresql.conf"

I think you also need to disable the tcp ports (`listen_addresses = ''`) to fix the darwin build, because on darwin they usually don't have sandbox enabled by default
