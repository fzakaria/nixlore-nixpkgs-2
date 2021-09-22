From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifont, unitfon_upper: 13.0.06 -> 14.0.01
Date: Wed, 22 Sep 2021 21:54:36 +0000
Message-ID: <138970.c925358165@nixpkgs.nixlore.dev>
In-Reply-To: <138970@nixpkgs.nixlore.dev>
References: <138970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138970#issuecomment-925358165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138970` at 4c513c6b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- grub2 (grub2_full ,grub2_light)
- grub2_efi
- grub2_pvgrub_image
- grub2_xen
- os-prober
- tests.trivial
- unifont
- unifont_upper
- woeusb

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/unifont/default.nix:30:3:
```
   |
30 |   installPhase =
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/fonts/unifont/default.nix:23:3:
```
   |
23 |   buildPhase =
   |   ^
```
--------

Result of `nixpkgs-review pr 138970` at 4c513c6b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- woeusb

  2 packages failed to build:

- grub2_pvgrub_image <https://gist.github.com/0541822efdd5ea1c86587dd498c93db0>
- grub2_xen <https://gist.github.com/52ff55c4623d622333f8dd125faf18ed>

  4 packages built successfully:

- grub2 (grub2_full ,grub2_light)
- grub2_efi
- unifont
- unifont_upper

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/fonts/unifont/default.nix:23:3:
```
   |
23 |   buildPhase =
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/unifont/default.nix:30:3:
```
   |
30 |   installPhase =
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
