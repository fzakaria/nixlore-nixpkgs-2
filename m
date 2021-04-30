From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 2019-08-26 -> v3.0.5
Date: Fri, 30 Apr 2021 13:19:49 +0000
Message-ID: <121266.c830089588@nixpkgs.nixlore.dev>
In-Reply-To: <121266@nixpkgs.nixlore.dev>
References: <121266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121266#issuecomment-830089588
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121266` at 435fff83 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.tuxedo-keyboard
- linuxPackages_hardkernel_4_14.tuxedo-keyboard
- linuxPackages_hardkernel_latest.tuxedo-keyboard
- linuxPackages_latest-libre.tuxedo-keyboard
- linuxPackages_testing_bcachefs.tuxedo-keyboard
- linuxPackages_xanmod.tuxedo-keyboard

  11 packages failed to build:

- linuxPackages.tuxedo-keyboard <https://gist.github.com/3444bad1f47d03e8b463d6f749766e5c> (linuxPackages_5_10.tuxedo-keyboard)
- linuxPackages_4_14.tuxedo-keyboard <https://gist.github.com/7512d10251a57fb5adad28a39cdea835>
- linuxPackages_4_19.tuxedo-keyboard <https://gist.github.com/af8d4dd7c6ca16c7a29d562807915883>
- linuxPackages_4_4.tuxedo-keyboard <https://gist.github.com/1e4df6c5cd2bdb006759cccc0cbbe348>
- linuxPackages_4_9.tuxedo-keyboard <https://gist.github.com/98b280a6cfa6af5292edd1394a7aae15>
- linuxPackages_5_11.tuxedo-keyboard <https://gist.github.com/ae25629311d011e9ffb2bcf7961ce10e> (linuxPackages_latest.tuxedo-keyboard)
- linuxPackages_5_4.tuxedo-keyboard <https://gist.github.com/84f8b741fa4827501b74d0e095c9cbe3>
- linuxPackages_hardened.tuxedo-keyboard <https://gist.github.com/39e199fcd5c9dfbd30712fab31bc315f>
- linuxPackages_latest_hardened.tuxedo-keyboard <https://gist.github.com/bb92b0dbf2e2fa47ae6687ba7004dbf9>
- linuxPackages_lqx.tuxedo-keyboard <https://gist.github.com/80e3e27f7f68a1ac1f0bc4e0ad146ca3>
- linuxPackages_zen.tuxedo-keyboard <https://gist.github.com/eaa718d123991bc7d3210c3d4066714c>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/tuxedo-keyboard/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/tuxedo-keyboard/default.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `kmod`.
Near pkgs/os-specific/linux/tuxedo-keyboard/default.nix:1:41:
```
  |
1 | { lib, stdenv, fetchFromGitHub, kernel, kmod }:
  |                                         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121266` at a872c3b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.tuxedo-keyboard
- linuxPackages_hardkernel_4_14.tuxedo-keyboard
- linuxPackages_hardkernel_latest.tuxedo-keyboard
- linuxPackages_latest-libre.tuxedo-keyboard

  13 packages failed to build:

- linuxPackages.tuxedo-keyboard <https://gist.github.com/7acc874f8d99a2dbd772a8c421fe36bb> (linuxPackages_5_10.tuxedo-keyboard)
- linuxPackages_4_14.tuxedo-keyboard <https://gist.github.com/eed665e2438ce7d08b911b22e438be60>
- linuxPackages_4_19.tuxedo-keyboard <https://gist.github.com/8387f7674d57dce0e93cf8a3b0138103>
- linuxPackages_4_4.tuxedo-keyboard <https://gist.github.com/845c3e4aa8db5512355fa41d6e9913fb>
- linuxPackages_4_9.tuxedo-keyboard <https://gist.github.com/588a7ea73778b3162c95ac3b3fc3d3ed>
- linuxPackages_5_11.tuxedo-keyboard <https://gist.github.com/d5961a2192c44e068a50ed237490808e> (linuxPackages_latest.tuxedo-keyboard)
- linuxPackages_5_4.tuxedo-keyboard <https://gist.github.com/16ac787e62f38d4ee5d8da11b7a29c04>
- linuxPackages_hardened.tuxedo-keyboard <https://gist.github.com/0203a696bdec672a495a47192909c3ac>
- linuxPackages_latest_hardened.tuxedo-keyboard <https://gist.github.com/a441406b8a87a4a85acafb54ff25a4be>
- linuxPackages_lqx.tuxedo-keyboard <https://gist.github.com/5bc7a8e4dd22804c492c7fad731f0041>
- linuxPackages_testing_bcachefs.tuxedo-keyboard <https://gist.github.com/19787a458ad66727f7a228782c04b4a1>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/a9566340e84e40fac4e84c14a8bb6e3a>
- linuxPackages_zen.tuxedo-keyboard <https://gist.github.com/cc9d4d17ab78a0e2a7b20ae674a53a42>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/tuxedo-keyboard/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
