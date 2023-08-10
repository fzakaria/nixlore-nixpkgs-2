From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Thu, 10 Aug 2023 15:24:50 +0000
Message-ID: <244612.rc1290309930@nixpkgs.nixlore.dev>
In-Reply-To: <244612.rc1288599038@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev> <244612.rc1288599038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#discussion_r1290309930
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

to me the goal should be to ensure users don't get the wrong python by accident, not prevent them from using an alternative python. In the current version, if you start a pure shell, and then run:
```
export RETICULATE_PYTHON=<my-coworkers-python>
R
library(reticulate)
py_config()
```
you don't get your coworker's python, which is surprising. And not sufficient to stop you anyway, you can simply run:
```
R
library(reticulate)
Sys.setenv("RETICULATE_PYTHON" = "<my-coworkers-python>")
py_config()
```
I think having the former return the requested python is preferable, but ultimately either is fine. Whichever you think is better
