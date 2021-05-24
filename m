From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk: 20.05 -> 21.05
Date: Mon, 24 May 2021 01:07:45 +0000
Message-ID: <124216.c846666694@nixpkgs.nixlore.dev>
In-Reply-To: <124216@nixpkgs.nixlore.dev>
References: <124216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124216#issuecomment-846666694
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124216` at 8ad77f35 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages-libre.dpdk
- linuxPackages_4_4.dpdk
- linuxPackages_4_9.dpdk
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_latest-libre.dpdk
- linuxPackages_testing_bcachefs.dpdk
- linuxPackages_xanmod.dpdk

  4 packages failed to build:

- linuxPackages_4_14.dpdk <https://gist.github.com/8d02956bd5f8a88896505387dfa15406>
- linuxPackages_5_4.dpdk <https://gist.github.com/b1bc042fd46e9da31abf975d95f76454>
- linuxPackages_latest_hardened.dpdk <https://gist.github.com/9ef9e22b6523efa679ee76e2190067e7>
- linuxPackages_zen.dpdk <https://gist.github.com/5bba8feab1a778dd3968c0e5f1e63932>

  8 packages skipped due to time constraints:

- dpdk
- odp-dpdk (linuxPackages.odp-dpdk)
- linuxPackages.dpdk (linuxPackages_5_10.dpdk)
- linuxPackages_4_19.dpdk
- linuxPackages_5_11.dpdk (linuxPackages_latest.dpdk)
- linuxPackages_5_12.dpdk
- linuxPackages_hardened.dpdk
- linuxPackages_lqx.dpdk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124216` at 8ad77f35 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.dpdk
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_latest-libre.dpdk
- ofp

  4 packages failed to build:

- linuxPackages.dpdk <https://gist.github.com/09bc0a1574fb7301e8826ed696d07a13> (linuxPackages_5_10.dpdk)
- linuxPackages_4_4.dpdk <https://gist.github.com/e48283accb62c86d6a8d4a16ff35b258>
- linuxPackages_hardened.dpdk <https://gist.github.com/aba51e1b7f34c16aa9a904cc01a55587>
- linuxPackages_zen.dpdk <https://gist.github.com/e4fbf24c752f170f7af39ad032ae2fcd>

  14 packages skipped due to time constraints:

- dpdk
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- linuxPackages_4_14.dpdk
- linuxPackages_4_19.dpdk
- linuxPackages_4_9.dpdk
- linuxPackages_5_11.dpdk (linuxPackages_latest.dpdk)
- linuxPackages_5_12.dpdk
- linuxPackages_5_4.dpdk
- linuxPackages_latest_hardened.dpdk
- ...

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/dpdk/default.nix:13:3:
```
   |
13 |   name = "dpdk-${version}" + lib.optionalString mod "-${kernel.version}";
   |   ^
```
Near pkgs/os-specific/linux/dpdk/default.nix:14:3:
```
   |
14 |   version = "21.05";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/dpdk/default.nix:70:5:
```
   |
70 |     license = with licenses; [ lgpl21 gpl2 bsd2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/dpdk/default.nix:70:5:
```
   |
70 |     license = with licenses; [ lgpl21 gpl2 bsd2 ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
