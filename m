From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Wed, 18 Jan 2023 00:49:02 +0000
Message-ID: <184041.rc1072977789@nixpkgs.nixlore.dev>
In-Reply-To: <184041.patch.80218f1dcaa1@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev> <184041.patch.80218f1dcaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#discussion_r1072977789
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.4.nix b/pkgs/development/compilers/ghc/9.2.4.nix
> @@ -71,7 +71,7 @@ assert !enableNativeBignum -> gmp != null;
>  assert (stdenv.targetPlatform != stdenv.hostPlatform) -> !enableHaddockProgram;
>  
>  let
> -  inherit (stdenv) buildPlatform hostPlatform targetPlatform;
> +  inherit (stdenv) hostPlatform targetPlatform;

Just leave these in, consistency between the expression makes them easier to update.
