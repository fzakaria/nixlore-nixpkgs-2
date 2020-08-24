From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix ghcjs 8.6
Date: Mon, 24 Aug 2020 05:26:04 +0000
Message-ID: <96141.rc475349951@nixpkgs.nixlore.dev>
In-Reply-To: <96141@nixpkgs.nixlore.dev>
References: <96141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96141#discussion_r475349951
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs-ng/default.nix b/pkgs/development/compilers/ghcjs-ng/default.nix
> @@ -102,7 +102,6 @@ in stdenv.mkDerivation {
>  
>      inherit passthru;
>  
> -    meta.broken = true; # build does not succeed
> -    meta.platforms = lib.platforms.none;  # passthru.bootPkgs.ghc.meta.platforms;
> +    meta.platforms = passthru.bootPkgs.ghc.meta.platforms;

Revert flags to indicate package is no longer broken.
