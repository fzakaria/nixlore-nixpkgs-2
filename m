From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Sun, 14 Mar 2021 03:17:47 +0000
Message-ID: <116274.rc593834122@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#discussion_r593834122
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -13,21 +20,32 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  installPhase = "";
> +  makeFlags = [
> +    "CARGO=${cargo}/bin/cargo"
> +    "PREFIX=${placeholder "out"}"
> +    "PROFILE=release"
> +    "INSTALLDIR_MAN=${placeholder "out"}/share/man/man1"
> +  ] ++ lib.optionals (prefix != null) [ "PROG_PREFIX=${prefix}" ]
> +  ++ lib.optionals buildMulticallBinary [ "MULTICALL=y" ];

Minor nit, but these can be `lib.optional` and then drop the `[ ]`:

```suggestion
  ] ++ lib.optional (prefix != null) "PROG_PREFIX=${prefix}"
  ++ lib.optional buildMulticallBinary "MULTICALL=y";
```
