From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 11 Apr 2022 18:27:31 +0000
Message-ID: <168213.rc847619004@nixpkgs.nixlore.dev>
In-Reply-To: <168213.rc847207970@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev> <168213.rc847207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#discussion_r847619004
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -12,7 +12,8 @@ assert stdenv.targetPlatform == stdenv.hostPlatform;
>  let
>    useLLVM = !stdenv.targetPlatform.isx86;
>  
> -  useNcurses6 = stdenv.hostPlatform.system == "x86_64-linux";
> +  useNcurses6 = stdenv.hostPlatform.system == "x86_64-linux"
> +                || stdenv.hostPlatform.isPower64;

Ah, okay.  Updated to account for this.

We should probably not have a default value here then, and should `throw` if the platform is not one of those for which somebody has manually checked this.
