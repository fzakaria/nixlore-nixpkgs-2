From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.launchpadlib: fix tests by using pytestCheckHook
Date: Sun, 21 Feb 2021 02:23:55 +0000
Message-ID: <113710.c782783552@nixpkgs.nixlore.dev>
In-Reply-To: <113710@nixpkgs.nixlore.dev>
References: <113710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113710#issuecomment-782783552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113710` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python39Packages.breezy
- python39Packages.check-manifest
- python39Packages.launchpadlib

13 packages built:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- devpi-client
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python37Packages.breezy
- python37Packages.check-manifest
- python37Packages.launchpadlib
- python38Packages.check-manifest
- python38Packages.launchpadlib
- vcstool

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nix-prefetch-bzr:

Package is missing a license

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:13:5:
```
   |
13 |     installPhase = ''
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

python37Packages.breezy:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/breezy/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.check-manifest:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.check-manifest:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
