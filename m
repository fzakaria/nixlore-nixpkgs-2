From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] treewide: mark broken for 20.09
Date: Mon, 26 Oct 2020 04:41:20 +0000
Message-ID: <101736.rc511716722@nixpkgs.nixlore.dev>
In-Reply-To: <101736@nixpkgs.nixlore.dev>
References: <101736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101736#discussion_r511716722
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -636,7 +636,8 @@ stdenv.mkDerivation ({
>  
>    };
>  
> -  meta = { inherit homepage license platforms; }
> +  meta = {
> +    broken = true; inherit homepage license platforms; }

This file is the builder for Haskell packages defined in nixpkgs (similar to `stdenv.mkDerivation` for normal packages).

It is probably a mistake to set `broken = true` here.

I imagine what happened is that there is some individual Haskell package that is not working and needs to be set as broken, but instead some sort of script just marked the general builder as broken instead.

Individual Haskell packages can be marked as broken in the file `pkgs/development/haskell-modules/hackage-packages.nix` on the release branches.  (Search for the string `broken` in this file to see what this looks like.)
