From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 09:01:24 +0000
Message-ID: <186276.rc957065014@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957065014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,177 @@
> [...]
> +  maybeEnterBuildAndTestSubdir =
> +    if buildAndTestSubdir != null then ''
> +      export CARGO_TARGET_DIR="$(pwd)/target"
> +      pushd ${buildAndTestSubdir}
> +    '' else "";
> +  maybeLeaveBuildAndTestSubdir = if buildAndTestSubdir != null then "popd" else "";
> +
> +  pgxPostgresMajor = builtins.head (lib.splitString "." postgresql.version);

```suggestion
  pgxPostgresMajor = lib.versions.major postgresql.version;
```
