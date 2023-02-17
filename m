From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.quarto: add quarto dependency
Date: Fri, 17 Feb 2023 02:17:54 +0000
Message-ID: <215430.rc1109211620@nixpkgs.nixlore.dev>
In-Reply-To: <215430.patch.c8c708b4ae14@nixpkgs.nixlore.dev>
References: <215430@nixpkgs.nixlore.dev> <215430.patch.c8c708b4ae14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215430#discussion_r1109211620
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1016,6 +1016,13 @@ let
>        '';
>      });
> 
> +    quarto = old.quarto.overrideDerivation (attrs: {
> +      postPatch = ''
> +        substituteInPlace "R/quarto.R" \
> +          --replace "path_env <- Sys.getenv(\"QUARTO_PATH\", unset = NA)" "path_env <- Sys.getenv(\"QUARTO_PATH\", unset = '${pkgs.quarto}/bin/quarto')"

```suggestion
          --replace "path_env <- Sys.getenv(\"QUARTO_PATH\", unset = NA)" "path_env <- Sys.getenv(\"QUARTO_PATH\", unset = '${lib.getBin pkgs.quarto}/bin/quarto')"
```
