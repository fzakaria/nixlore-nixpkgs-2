From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: make AppRun substitutions constistent
Date: Sat, 17 Apr 2021 11:43:25 +0000
Message-ID: <119699.c821810101@nixpkgs.nixlore.dev>
In-Reply-To: <119699@nixpkgs.nixlore.dev>
References: <119699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119699#issuecomment-821810101
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119699` at 28de4ac6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- runwayml <https://gist.github.com/baf5fd169e8223877a117738518b314c>

  9 packages built successfully:

- apple-music-electron
- betterdiscord-installer
- crypto-org-wallet
- lbry
- nuclear
- pcloud
- timeular
- trezor-suite
- zettlr

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/pcloud/default.nix:66:3:
```
   |
66 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `makeDesktopItem`.
Near pkgs/applications/blockchains/crypto-org-wallet.nix:1:18:
```
  |
1 | { lib, fetchurl, makeDesktopItem, appimageTools, imagemagick }:
  |                  ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
