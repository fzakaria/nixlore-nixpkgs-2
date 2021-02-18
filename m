From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripgrep: Add installCheckPhase
Date: Thu, 18 Feb 2021 19:45:04 +0000
Message-ID: <113621.c781591856@nixpkgs.nixlore.dev>
In-Reply-To: <113621@nixpkgs.nixlore.dev>
References: <113621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113621#issuecomment-781591856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113621` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

7 packages built:

- bat-extras.batgrep
- code-server
- haskellPackages.neuron
- neuron-notes
- ripgrep
- ripgrep-all
- spacevim

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bat-extras.batgrep:

Unused argument: `callPackage`.
Near pkgs/tools/misc/bat-extras/default.nix:1:16:
```
  |
1 | { lib, stdenv, callPackage, fetchFromGitHub, bash, makeWrapper, bat
  |                ^
```
code-server:

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/servers/code-server/default.nix:131:3:
```
    |
131 |   configurePhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/code-server/default.nix:153:3:
```
    |
153 |   buildPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/code-server/default.nix:200:3:
```
    |
200 |   installPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

ripgrep:

Unused argument: `nixosTests`.
Near pkgs/tools/text/ripgrep/default.nix:2:3:
```
  |
2 | , nixosTests
  |   ^
```
spacevim:

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/spacevim/default.nix:27:3:
```
   |
27 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/spacevim/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/editors/spacevim/default.nix:32:15:
```
   |
32 |   patches = [ ./helptags.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
