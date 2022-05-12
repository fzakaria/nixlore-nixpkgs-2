From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpc: fix build on aarch64
Date: Thu, 12 May 2022 20:56:52 +0000
Message-ID: <172747.rc871803549@nixpkgs.nixlore.dev>
In-Reply-To: <172747.patch.da2f2d49a6b5@nixpkgs.nixlore.dev>
References: <172747@nixpkgs.nixlore.dev> <172747.patch.da2f2d49a6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172747#discussion_r871803549
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
> @@ -17,7 +17,14 @@ stdenv.mkDerivation rec {
>    # Patch paths for linux systems. Other platforms will need their own patches.
>    patches = [
>      ./mark-paths.patch # mark paths for later substitution in postPatch
> -  ];
> +  ] ++ lib.optional stdenv.isAarch64 (fetchpatch {
> +    # backport upstream patch for aarch64 glibc 2.34
> +    url = "https://gitlab.com/freepascal.org/fpc/source/-/commit/a20a7e3497bccf3415bf47ccc55f133eb9d6d6a0.patch";

https://gitlab.com/freepascal.org/fpc/source/-/commit/a20a7e3497bccf3415bf47ccc55f133eb9d6d6a0
