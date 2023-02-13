From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 13 Feb 2023 10:35:28 +0000
Message-ID: <186276.rc1104274604@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1104274604
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,161 @@
> [...]
> +    cargo-pgx pgx init "--pg${pgxPostgresMajor}" ${postgresql}/bin/pg_config
> +    echo "unix_socket_directories = '$(mktemp -d)'" > "$PGDATA/postgresql.conf"
> +
> +    # This is primarily for Mac or other Nix systems that don't use the nixbld user.
> +    export USER="$(whoami)"
> +    pg_ctl start
> +    createuser -h localhost --superuser --createdb "$USER" || true
> +    pg_ctl stop

Can we move the pg_ctl stop to the `postCheck` phase? I'm thinking of starting the server in preBuild and shutting it down in postCheck.
