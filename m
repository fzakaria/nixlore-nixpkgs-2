From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Sun, 14 Mar 2021 03:21:32 +0000
Message-ID: <116274.rc593834474@nixpkgs.nixlore.dev>
In-Reply-To: <116274.rc593834122@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev> <116274.rc593834122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#discussion_r593834474
X-GitHub-Login: jtojnar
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

One benefit of `optionals` is that more items can be added easily. Also another benefit is that it will fail loudly when list is not passed to it, while `optional` will happily accept list value making it easy to accidentally create lists containing lists. For that reason alone, I tend to avoid `optional`.
