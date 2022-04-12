From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: don't lose packageOverrides for native-bignum and integer-simple
Date: Tue, 12 Apr 2022 05:16:50 +0000
Message-ID: <167956.rc847977676@nixpkgs.nixlore.dev>
In-Reply-To: <167956.rc846617392@nixpkgs.nixlore.dev>
References: <167956@nixpkgs.nixlore.dev> <167956.rc846617392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167956#discussion_r847977676
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -245,29 +245,43 @@ in {
> [...]
> +            ghc = bh.compiler.integer-simple.${name};
> +            buildHaskellPackages = bh.packages.integer-simple.${name};
> +            overrides =
> +              pkgs.lib.composeExtensions
> +                (oldAttrs.overrides or (_: _: {}))
> +                (_: _: {
> +                  integer-simple = null;
> +                  integer-gmp = null;

Good call, I fixed this in 1be5cae549b.
