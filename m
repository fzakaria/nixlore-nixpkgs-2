From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: reflect changed libdir location for hadrian built GHCs
Date: Sun, 05 Feb 2023 06:27:55 +0000
Message-ID: <212107.rc1096630398@nixpkgs.nixlore.dev>
In-Reply-To: <212107.patch.cadb3aff0007@nixpkgs.nixlore.dev>
References: <212107@nixpkgs.nixlore.dev> <212107.patch.cadb3aff0007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212107#discussion_r1096630398
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -199,15 +199,16 @@ let
> [...]
>      (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghcNameWithPrefix}")
>      (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
>    ] ++ optionals stdenv.hasCC [
>      "--with-gcc=$CC" # Clang won't work without that extra information.
>    ] ++ [
>      "--package-db=$packageConfDir"
> -    (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/lib/${ghcNameWithPrefix}/${pname}-${version}")
> +    (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/${mkGhcLibdir ghc}/${pname}-${version}")

Nitpick, but maybe this could be:

```suggestion
    (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/${ghcLibdir}/${pname}-${version}")
```
