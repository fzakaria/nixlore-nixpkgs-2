From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: don't lose packageOverrides for native-bignum and integer-simple
Date: Sat, 09 Apr 2022 10:54:12 +0000
Message-ID: <167956.rc846617428@nixpkgs.nixlore.dev>
In-Reply-To: <167956.patch.1be5cae549b0@nixpkgs.nixlore.dev>
References: <167956@nixpkgs.nixlore.dev> <167956.patch.1be5cae549b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167956#discussion_r846617428
X-GitHub-Login: sternenseemann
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

This line can be dropped as it's `null` already in all `configuration*.nix` files, so we can drop this `composeExtensions` thing altogether.

With `native-bignum`, apparently, the alternative bignum backend is always included with GHC, even if GMP is used by default. With `integer-simple` GHCs, `integer-gmp` is always (like for `native-bignum`) included, but not `integer-simple`.
