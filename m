From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc98: init at 9.8.1
Date: Wed, 11 Oct 2023 10:53:41 +0000
Message-ID: <260138.rc1354708845@nixpkgs.nixlore.dev>
In-Reply-To: <260138.rc1351489757@nixpkgs.nixlore.dev>
References: <260138@nixpkgs.nixlore.dev> <260138.rc1351489757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260138#discussion_r1354708845
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -397,6 +401,25 @@ in {
>        llvmPackages = pkgs.llvmPackages_15;
>      };
>      ghc96 = compiler.ghc963;
> +    ghc981 = callPackage ../development/compilers/ghc/9.8.1.nix {
> +      bootPkgs =
> +        # For GHC 9.2 no armv7l bindists are available.

The bootstrap compiler probably needs to be a binary package? When copying the existing `*-binary.nix` files, beware of https://github.com/NixOS/nixpkgs/pull/260410.
