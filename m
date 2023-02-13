From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 13 Feb 2023 10:37:28 +0000
Message-ID: <186276.rc1104276817@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1104276817
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,161 @@
> [...]
> +  # we forgot parentheses
> +  finalArgs = argsForBuildRustPackage // {
> +    buildInputs = (args.buildInputs or [ ]) ++ lib.optionals stdenv.isDarwin [ Security ];
> +
> +    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
> +      cargo-pgx
> +      postgresql
> +      rustPlatform.rust.rustc

rustPlatform already adds [rustc to nativeBuildInputs](https://github.com/NixOS/nixpkgs/blob/82b4c24705340bceed0d463d3d897b6ebcbd7550/pkgs/build-support/rust/build-rust-package/default.nix#L132)
```suggestion
```
