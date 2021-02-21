From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skawarePackages: updates released on 15 Feb 2021
Date: Sun, 21 Feb 2021 04:22:16 +0000
Message-ID: <113782.c782794565@nixpkgs.nixlore.dev>
In-Reply-To: <113782@nixpkgs.nixlore.dev>
References: <113782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113782#issuecomment-782794565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113782` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- fdtools: plain log <https://termbin.com/axol>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/cf2037c16635832f2ba17f83786289f5/raw/index.html>
- sdnotify-wrapper: plain log <https://termbin.com/jr9o>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/793f9ee23d8723971e024dc134a62abf/raw/index.html>
- (skawarePackages.sdnotify-wrapper): log was empty

8 packages built:

- execline (skawarePackages.execline)
- nsss (skawarePackages.nsss)
- s6 (skawarePackages.s6)
- s6-dns (skawarePackages.s6-dns)
- s6-networking (skawarePackages.s6-networking)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- skalibs (skawarePackages.skalibs)
- utmps (skawarePackages.utmps)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fdtools:

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/misc/fdtools/default.nix:21:3:
```
   |
21 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/misc/fdtools/default.nix:31:3:
```
   |
31 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/fdtools/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/fdtools/default.nix:75:5:
```
   |
75 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/fdtools/default.nix:16:15:
```
   |
16 |   patches = [ ./new-skalibs.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
