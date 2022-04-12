From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: don't lose packageOverrides for native-bignum and integer-simple
Date: Tue, 12 Apr 2022 05:17:20 +0000
Message-ID: <167956.rc847978003@nixpkgs.nixlore.dev>
In-Reply-To: <167956.rc846617428@nixpkgs.nixlore.dev>
References: <167956@nixpkgs.nixlore.dev> <167956.rc846617428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167956#discussion_r847978003
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -245,29 +245,43 @@ in {
> [...]
> +        (name:
> +          packages.${name}.override (oldAttrs: {
> +            ghc = bh.compiler.native-bignum.${name};
> +            buildHaskellPackages = bh.packages.native-bignum.${name};
> +            overrides =
> +              pkgs.lib.composeExtensions
> +                (oldAttrs.overrides or (_: _: {}))
> +                (_: _: { integer-gmp = null; });

Fixed in 1be5cae549b0f8a85915062450808ce58939bac1.
