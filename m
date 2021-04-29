From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] Backport of displaylink 5.4.0
Date: Thu, 29 Apr 2021 16:31:10 +0000
Message-ID: <121176.c829395169@nixpkgs.nixlore.dev>
In-Reply-To: <121176@nixpkgs.nixlore.dev>
References: <121176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121176#issuecomment-829395169
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121176` at 001d0053 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages_4_14.evdi
- linuxPackages_4_4.evdi
- linuxPackages_4_9.evdi
- linuxPackages_hardkernel_4_14.evdi
- linuxPackages_hardkernel_latest.evdi

  1 package failed to build:

- linuxPackages_latest-libre.evdi <https://gist.github.com/98c20378c61ee96b3f99efbb96512d5a>

  1 package skipped due to time constraints:

- displaylink

  13 packages built successfully:

- linuxPackages-libre.evdi
- linuxPackages.evdi (linuxPackages_5_4.evdi)
- linuxPackages_4_19.evdi
- linuxPackages_5_10.evdi
- linuxPackages_5_11.evdi (linuxPackages_latest.evdi)
- linuxPackages_hardened.evdi
- linuxPackages_latest_hardened.evdi
- linuxPackages_latest_xen_dom0.evdi
- linuxPackages_latest_xen_dom0_hardened.evdi
- linuxPackages_testing_bcachefs.evdi
- linuxPackages_xen_dom0.evdi
- linuxPackages_xen_dom0_hardened.evdi
- linuxPackages_zen.evdi

  3 suggestions:

- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/os-specific/linux/displaylink/default.nix:2:53:
```
  |
2 |   libusb1, evdi, systemd, makeWrapper, requireFile, substituteAll }:
  |                                                     ^
```
- warning: unused-argument

Unused argument: `systemd`.
Near pkgs/os-specific/linux/displaylink/default.nix:2:18:
```
  |
2 |   libusb1, evdi, systemd, makeWrapper, requireFile, substituteAll }:
  |                  ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/displaylink/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
