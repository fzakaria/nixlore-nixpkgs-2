From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Thu, 10 Aug 2023 23:03:21 +0000
Message-ID: <244612.rc1290757994@nixpkgs.nixlore.dev>
In-Reply-To: <244612.rc1288599038@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev> <244612.rc1288599038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#discussion_r1290757994
X-GitHub-Login: jbedo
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

I too wish to have least surprise and maximum functionality of the original package. Above, we discussed that state in project directories like venvs should be overridden, but now you're suggesting state in environment variables should not be overridden. At this point I think it's unclear what the priority of different state is and if this is universally shared amongst reticulate users.

I note that in your example you don't get your coworker's python only if a python has been declared in the nix config, and as you note if it has been declared you can still force override it explicitly, albeit in a non-intuitive way.
