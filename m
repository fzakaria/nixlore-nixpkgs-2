From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 13 Feb 2023 11:52:48 +0000
Message-ID: <186276.rc1104367626@nixpkgs.nixlore.dev>
In-Reply-To: <186276.rc1104277170@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.rc1104277170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1104367626
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,161 @@
> [...]
> +  finalArgs = argsForBuildRustPackage // {
> +    buildInputs = (args.buildInputs or [ ]) ++ lib.optionals stdenv.isDarwin [ Security ];
> +
> +    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
> +      cargo-pgx
> +      postgresql
> +      rustPlatform.rust.rustc
> +      pkg-config

IIRC `cargo pgx` calls pkgs-config, but I will check this and remove it, if it isn't needed.
