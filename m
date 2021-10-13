From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.h2o: disable JAR fetching while in nix build
Date: Wed, 13 Oct 2021 15:38:27 +0000
Message-ID: <136959.rc728199568@nixpkgs.nixlore.dev>
In-Reply-To: <136959.patch.e26f35b8cedb@nixpkgs.nixlore.dev>
References: <136959@nixpkgs.nixlore.dev> <136959.patch.e26f35b8cedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136959#discussion_r728199568
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -998,6 +998,14 @@ let
>        '';
>      });
>  
> +    h2o = old.h2o.overrideDerivation (attrs: {
> +      preConfigure = ''
> +        echo > R/zzz.R

A couple nits: 'zzz.R' is a bit obscure to non-R-experts and perhaps deserves a comment.  Also, perhaps it's best just to remove the call to download data rather than the other functions in this file?
