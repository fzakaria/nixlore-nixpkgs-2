From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 21 Oct 2020 00:49:13 +0000
Message-ID: <101214.rc508924778@nixpkgs.nixlore.dev>
In-Reply-To: <101214.patch.1c2ee215abdf@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev> <101214.patch.1c2ee215abdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#discussion_r508924778
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -85,7 +88,10 @@ in {
>        llvmPackages = pkgs.llvmPackages_9;
>      };
>      ghc8102 = callPackage ../development/compilers/ghc/8.10.2.nix {
> -      bootPkgs = packages.ghc865Binary;
> +      bootPkgs = if stdenv.isAarch64 then
> +          packages.ghc8102Binary
> +        else
> +          packages.ghc865Binary;

You might want to add a comment here as well explaining why this is necessary (so that someone doesn't accidentally try to change it in the future).
