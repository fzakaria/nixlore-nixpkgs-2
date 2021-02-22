From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zotero: 5.0.89 -> 5.0.95
Date: Mon, 22 Feb 2021 07:29:46 +0000
Message-ID: <113964.c783155401@nixpkgs.nixlore.dev>
In-Reply-To: <113964@nixpkgs.nixlore.dev>
References: <113964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113964#issuecomment-783155401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113964` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- zotero

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

zotero:

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/zotero/default.nix:144:5:
```
    |
144 |     license = licenses.agpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/office/zotero/default.nix:89:3:
```
   |
89 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/office/zotero/default.nix:141:3:
```
    |
141 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/zotero/default.nix:106:3:
```
    |
106 |   installPhase =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
