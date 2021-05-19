From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [ZHF] linuxPackages.dpdk: 20.05 -> 21.02, fix build
Date: Wed, 19 May 2021 04:11:16 +0000
Message-ID: <123605.c843731160@nixpkgs.nixlore.dev>
In-Reply-To: <123605@nixpkgs.nixlore.dev>
References: <123605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123605#issuecomment-843731160
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123605` at 9b711340 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.dpdk
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_latest-libre.dpdk
- ofp

  15 packages skipped due to time constraints:

- dpdk
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- linuxPackages_4_14.dpdk
- linuxPackages_4_19.dpdk
- linuxPackages_4_4.dpdk
- linuxPackages_4_9.dpdk
- linuxPackages_5_11.dpdk (linuxPackages_latest.dpdk)
- linuxPackages_5_12.dpdk
- linuxPackages_5_4.dpdk
- ...

  4 packages built successfully:

- linuxPackages.dpdk (linuxPackages_5_10.dpdk)
- linuxPackages_hardened.dpdk
- linuxPackages_xanmod.dpdk
- linuxPackages_zen.dpdk

  4 suggestions:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/os-specific/linux/dpdk/default.nix:70:3:
```
   |
70 |   enableParallelBuilding = true;
   |   ^
```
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
14 |   version = "21.02";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/dpdk/default.nix:75:5:
```
   |
75 |     license = with licenses; [ lgpl21 gpl2 bsd2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/dpdk/default.nix:75:5:
```
   |
75 |     license = with licenses; [ lgpl21 gpl2 bsd2 ];
   |     ^
```
