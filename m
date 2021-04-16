From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] displaylink: 5.3.1 -> 5.4.0 (+evdi)
Date: Fri, 16 Apr 2021 23:20:42 +0000
Message-ID: <119664.c821719881@nixpkgs.nixlore.dev>
In-Reply-To: <119664@nixpkgs.nixlore.dev>
References: <119664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119664#issuecomment-821719881
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119664` at dc974c47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.evdi
- linuxPackages_4_4.evdi
- linuxPackages_hardkernel_4_14.evdi
- linuxPackages_hardkernel_latest.evdi
- linuxPackages_latest-libre.evdi

  2 packages failed to build:

- linuxPackages_4_14.evdi <https://gist.github.com/73511c1f3551bee04589d6a79eb1b6b9>
- linuxPackages_4_9.evdi <https://gist.github.com/40b2bd31e659f745bffb52492b6d4a10>

  1 package skipped due to time constraints:

- displaylink

  14 packages built successfully:

- linuxPackages.evdi (linuxPackages_5_10.evdi)
- linuxPackages_4_19.evdi
- linuxPackages_5_11.evdi (linuxPackages_latest.evdi)
- linuxPackages_5_4.evdi
- linuxPackages_hardened.evdi
- linuxPackages_latest_hardened.evdi
- linuxPackages_latest_xen_dom0.evdi
- linuxPackages_latest_xen_dom0_hardened.evdi
- linuxPackages_lqx.evdi
- linuxPackages_testing_bcachefs.evdi
- linuxPackages_xanmod.evdi
- linuxPackages_xen_dom0.evdi
- linuxPackages_xen_dom0_hardened.evdi
- linuxPackages_zen.evdi

  7 suggestions:

- warning: unused-argument

Unused argument: `systemd`.
Near pkgs/os-specific/linux/displaylink/default.nix:7:3:
```
  |
7 | , systemd
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/evdi/default.nix:34:5:
```
   |
34 |     license = with licenses; [ lgpl21 gpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/evdi/default.nix:34:5:
```
   |
34 |     license = with licenses; [ lgpl21 gpl2 ];
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/os-specific/linux/evdi/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, kernel, libdrm }:
  |                                 ^
```
- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/os-specific/linux/displaylink/default.nix:10:3:
```
   |
10 | , substituteAll
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/displaylink/default.nix:51:3:
```
   |
51 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/evdi/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
