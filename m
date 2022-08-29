From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 09:02:15 +0000
Message-ID: <186276.rc957065754@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957065754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,177 @@
> [...]
> +    export PGX_HOME=$(mktemp -d)
> +    mkdir -p $PGX_HOME/${pgxPostgresMajor}
> +
> +    cp -r -L ${postgresql}/. $PGX_HOME/${pgxPostgresMajor}/
> +    chmod -R ugo+w $PGX_HOME/${pgxPostgresMajor}
> +    cp -r -L ${postgresql.lib}/lib/. $PGX_HOME/${pgxPostgresMajor}/lib/
> +
> +    ${cargo-pgx}/bin/cargo-pgx pgx init \

```suggestion
    cargo-pgx pgx init \
```

cargo-pgx must be in nativeBuildInputs or cross compiling does not work.
