From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 09:04:02 +0000
Message-ID: <186276.rc957067400@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957067400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,177 @@
> [...]
> +  # we forgot parentheses
> +  finalArgs = argsForBuildRustPackage // {
> +    buildInputs = (args.buildInputs or [ ]) ++ [ postgresql ] ++ lib.optionals stdenv.isDarwin [ Security ];
> +
> +    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
> +      cargo-pgx
> +      rustc
> +      rustfmt

```suggestion
```
Why do we need to format something? We shouldn't do this to prevent regressions when updating rustfmt.
