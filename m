From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 13 Feb 2023 12:09:37 +0000
Message-ID: <186276.rc1104383754@nixpkgs.nixlore.dev>
In-Reply-To: <186276.rc1104291064@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.rc1104291064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1104383754
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,161 @@
> [...]
> +  # so we don't accidentally `(rustPlatform.buildRustPackage argsForBuildRustPackage) // { ... }` because
> +  # we forgot parentheses
> +  finalArgs = argsForBuildRustPackage // {
> +    buildInputs = (args.buildInputs or [ ]) ++ lib.optionals stdenv.isDarwin [ Security ];
> +
> +    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
> +      cargo-pgx
> +      postgresql

Hmm. Maybe timescaledb-toolkit isn't easily cross compiled. `cargo pgx` wants to call `pg_config` so we need the postgresql derivation having the timescaledb-toolkits build platform as host platform.

But on the other hand, it builds a library, which hopefully isn't linked against anything from that postgresql package, but just uses the header files from that package and declares some symbols to be resolved at runtime, so it should work against postgresql compiled for a different platform, if cross compiled.

So timescaledb-toolkit shouldn't use anything from that postgresql derivation at runtime.

That is just my understanding.

I will test that, if I can. (Don't you need to by a mac to do darwin builds?)
