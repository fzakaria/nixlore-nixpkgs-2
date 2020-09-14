From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sbv: fix tests
Date: Mon, 14 Sep 2020 06:52:28 +0000
Message-ID: <97958.rc487687525@nixpkgs.nixlore.dev>
In-Reply-To: <97958.patch.82954bd02c07@nixpkgs.nixlore.dev>
References: <97958@nixpkgs.nixlore.dev> <97958.patch.82954bd02c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97958#discussion_r487687525
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -571,9 +571,20 @@ self: super: builtins.intersectAttrs super {
> [...]
> +      sed -i -e 's|"abc"|"${pkgs.abc-verifier}/bin/abc"|' Data/SBV/Provers/ABC.hs
> +      sed -i -e 's|"boolector"|"${pkgs.boolector}/bin/boolector"|' Data/SBV/Provers/Boolector.hs
> +      sed -i -e 's|"cvc4"|"${pkgs.cvc4}/bin/cvc4"|' Data/SBV/Provers/CVC4.hs
> +      sed -i -e 's|"yices-smt2"|"${pkgs.yices}/bin/yices-smt2"|' Data/SBV/Provers/Yices.hs
> +      sed -i -e 's|"z3"|"${pkgs.z3}/bin/z3"|' Data/SBV/Provers/Z3.hs
> +
> +      sed -i -e 's|\[abc, boolector, cvc4, mathSAT, yices, z3, dReal\]|[abc, boolector, cvc4, yices, z3]|' SBVTestSuite/SBVConnectionTest.hs
> +   '';

I feel like this solution is somewhat unfortunate, since now sbv will have dependencies on these various solvers even if you don't use them.

But since this was the original way the package was setup (using `sed` to get a path to `z3`), I guess it we can continue using it like this.

Could you change the base branch for this to `haskell-updates`?
