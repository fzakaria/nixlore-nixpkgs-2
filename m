From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bup: Fix par2 path patching
Date: Mon, 22 Feb 2021 07:11:32 +0000
Message-ID: <113898.c783145738@nixpkgs.nixlore.dev>
In-Reply-To: <113898@nixpkgs.nixlore.dev>
References: <113898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113898#issuecomment-783145738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113898` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- bup
- git-annex (haskellPackages.git-annex)
- python37Packages.git-annex-adapter
- python38Packages.git-annex-adapter
- python39Packages.git-annex-adapter

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bup:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern './format-subst.pl' doesn't match anything in file 'Makefile'
```
Please check the offending substituteInPlace for typos or changes in source.

git-annex:

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/haskell-modules/generic-builder.nix:659:59:
```
    |
659 | // optionalAttrs (args ? checkPhase)             { inherit checkPhase; }
    |                                                           ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/haskell-modules/generic-builder.nix:665:59:
```
    |
665 | // optionalAttrs (args ? installPhase)           { inherit installPhase; }
    |                                                           ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/haskell-modules/generic-builder.nix:640:19:
```
    |
640 |   meta = { inherit homepage license platforms; }
    |                   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
