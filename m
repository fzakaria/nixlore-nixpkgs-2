From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Fri, 11 Aug 2023 00:23:54 +0000
Message-ID: <244612.rc1290794432@nixpkgs.nixlore.dev>
In-Reply-To: <244612.rc1288599038@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev> <244612.rc1288599038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#discussion_r1290794432
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1321,6 +1321,16 @@ let
> [...]
>      });
> 
> +    reticulate = old.reticulate.overrideAttrs (_: {
> +      preConfigure = ''
> +        if [ ! -z ''${python+x} ] ; then
> +          substituteInPlace R/zzz.R --replace \
> +            ".onLoad <- function(libname, pkgname) {" \
> +            ".onLoad <- function(libname, pkgname) { Sys.setenv(RETICULATE_PYTHON='$python/bin/python');"

It is also a bad assumption because of .Renviron and .Rprofile anyway
