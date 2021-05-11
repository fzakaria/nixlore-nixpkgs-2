From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dpdk: 20.05 -> 21.02
Date: Tue, 11 May 2021 15:45:31 +0000
Message-ID: <122588.c838715531@nixpkgs.nixlore.dev>
In-Reply-To: <122588@nixpkgs.nixlore.dev>
References: <122588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122588#issuecomment-838715531
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122588` at 414f54c4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.dpdk
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_latest-libre.dpdk
- linuxPackages_testing_bcachefs.dpdk
- linuxPackages_xanmod.dpdk

  4 packages failed to build:

- linuxPackages_hardened.dpdk <https://gist.github.com/29b809cb4dac96ba86c6062408f0a5da>
- linuxPackages_latest_hardened.dpdk <https://gist.github.com/4e48cdb386c1e80c732acd78a9570441>
- linuxPackages_lqx.dpdk <https://gist.github.com/de7b263292869b50da6cde6474e8b1ff>
- linuxPackages_zen.dpdk <https://gist.github.com/c02fb74af58fd4a48aedc75f4f2697c7>

  9 packages skipped due to time constraints:

- dpdk
- odp-dpdk (linuxPackages.odp-dpdk)
- linuxPackages.dpdk (linuxPackages_5_10.dpdk)
- linuxPackages_4_14.dpdk
- linuxPackages_4_19.dpdk
- linuxPackages_4_4.dpdk
- linuxPackages_4_9.dpdk
- linuxPackages_5_11.dpdk (linuxPackages_latest.dpdk)
- linuxPackages_5_4.dpdk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122588` at 414f54c4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.dpdk
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_latest-libre.dpdk
- ofp

  13 packages skipped due to time constraints:

- dpdk
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- linuxPackages.dpdk (linuxPackages_5_10.dpdk)
- linuxPackages_4_14.dpdk
- linuxPackages_5_11.dpdk (linuxPackages_latest.dpdk)
- linuxPackages_hardened.dpdk
- linuxPackages_latest_hardened.dpdk
- linuxPackages_lqx.dpdk
- linuxPackages_testing_bcachefs.dpdk
- ...

  4 packages built successfully:

- linuxPackages_4_19.dpdk
- linuxPackages_4_4.dpdk
- linuxPackages_4_9.dpdk
- linuxPackages_5_4.dpdk

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/dpdk/default.nix:73:5:
```
   |
73 |     license = with licenses; [ lgpl21 gpl2 bsd2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/dpdk/default.nix:73:5:
```
   |
73 |     license = with licenses; [ lgpl21 gpl2 bsd2 ];
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/os-specific/linux/dpdk/default.nix:68:3:
```
   |
68 |   enableParallelBuilding = true;
   |   ^
```
