From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8812au: 5.6.4.2_35491.20200702 -> 5.9.3.2_20210427
Date: Fri, 07 May 2021 23:36:23 +0000
Message-ID: <122121.c834863776@nixpkgs.nixlore.dev>
In-Reply-To: <122121@nixpkgs.nixlore.dev>
References: <122121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122121#issuecomment-834863776
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122121` at 6252752e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.rtl8812au
- linuxPackages_hardkernel_4_14.rtl8812au
- linuxPackages_hardkernel_latest.rtl8812au
- linuxPackages_latest-libre.rtl8812au

  2 packages failed to build:

- linuxPackages_hardened.rtl8812au <https://gist.github.com/dd670d663389c1b4b4ea2dc8e135494f>
- linuxPackages_latest_hardened.rtl8812au <https://gist.github.com/37b1dd7f705be17e2bb0fee5e7e50373>

  11 packages built successfully:

- linuxPackages.rtl8812au (linuxPackages_5_10.rtl8812au)
- linuxPackages_4_14.rtl8812au
- linuxPackages_4_19.rtl8812au
- linuxPackages_4_4.rtl8812au
- linuxPackages_4_9.rtl8812au
- linuxPackages_5_11.rtl8812au (linuxPackages_latest.rtl8812au)
- linuxPackages_5_4.rtl8812au
- linuxPackages_lqx.rtl8812au
- linuxPackages_testing_bcachefs.rtl8812au
- linuxPackages_xanmod.rtl8812au
- linuxPackages_zen.rtl8812au

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/rtl8812au/default.nix:46:5:
```
   |
46 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/rtl8812au/default.nix:48:5:
```
   |
48 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/rtl8812au/default.nix:4:3:
```
  |
4 |   name = "rtl8812au-${kernel.version}-${version}";
  |   ^
```
Near pkgs/os-specific/linux/rtl8812au/default.nix:5:3:
```
  |
5 |   version = "5.9.3.2_20210427";
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
