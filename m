From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbp2018-bridge-drv: fix source
Date: Tue, 11 May 2021 07:43:04 +0000
Message-ID: <122542.c838005363@nixpkgs.nixlore.dev>
In-Reply-To: <122542@nixpkgs.nixlore.dev>
References: <122542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122542#issuecomment-838005363
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122542` at 101c75fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.mbp2018-bridge-drv
- linuxPackages_hardkernel_4_14.mbp2018-bridge-drv
- linuxPackages_hardkernel_latest.mbp2018-bridge-drv
- linuxPackages_latest-libre.mbp2018-bridge-drv
- linuxPackages_testing_bcachefs.mbp2018-bridge-drv
- linuxPackages_xanmod.mbp2018-bridge-drv

  4 packages failed to build:

- linuxPackages_4_14.mbp2018-bridge-drv <https://gist.github.com/56faa9e4a779309c49da5baa8f64ac8f>
- linuxPackages_4_19.mbp2018-bridge-drv <https://gist.github.com/405f7bd2dca7824bd6359fd620639b14>
- linuxPackages_4_4.mbp2018-bridge-drv <https://gist.github.com/5d70c474342a760a6569c634ad4a0405>
- linuxPackages_4_9.mbp2018-bridge-drv <https://gist.github.com/eaa02b451c52d13782e158a03fa19671>

  7 packages built successfully:

- linuxPackages.mbp2018-bridge-drv (linuxPackages_5_10.mbp2018-bridge-drv)
- linuxPackages_5_11.mbp2018-bridge-drv (linuxPackages_latest.mbp2018-bridge-drv)
- linuxPackages_5_4.mbp2018-bridge-drv
- linuxPackages_hardened.mbp2018-bridge-drv
- linuxPackages_latest_hardened.mbp2018-bridge-drv
- linuxPackages_lqx.mbp2018-bridge-drv
- linuxPackages_zen.mbp2018-bridge-drv

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix:14:3:
```
   |
14 |   buildPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
