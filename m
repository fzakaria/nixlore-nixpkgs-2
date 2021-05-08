From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8812au: 5.6.4.2 -> 5.9.3.2
Date: Sat, 08 May 2021 12:38:02 +0000
Message-ID: <122188.c835343234@nixpkgs.nixlore.dev>
In-Reply-To: <122188@nixpkgs.nixlore.dev>
References: <122188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122188#issuecomment-835343234
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122188` at 2cdab46a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.rtl8812au
- linuxPackages_hardkernel_4_14.rtl8812au
- linuxPackages_hardkernel_latest.rtl8812au
- linuxPackages_latest-libre.rtl8812au
- linuxPackages_testing_bcachefs.rtl8812au
- linuxPackages_xanmod.rtl8812au

  4 packages failed to build:

- linuxPackages_4_4.rtl8812au <https://gist.github.com/a7d1ab8d874eea87db9cfe9399e2833a>
- linuxPackages_4_9.rtl8812au <https://gist.github.com/7aa4cadec4318ae56fb101a176f346e8>
- linuxPackages_hardened.rtl8812au <https://gist.github.com/e7a03c6e2fd58763e27282160d60884c>
- linuxPackages_latest_hardened.rtl8812au <https://gist.github.com/d97ad2e3da2a1111a3fad5f551de08fd>

  7 packages built successfully:

- linuxPackages.rtl8812au (linuxPackages_5_10.rtl8812au)
- linuxPackages_4_14.rtl8812au
- linuxPackages_4_19.rtl8812au
- linuxPackages_5_11.rtl8812au (linuxPackages_latest.rtl8812au)
- linuxPackages_5_4.rtl8812au
- linuxPackages_lqx.rtl8812au
- linuxPackages_zen.rtl8812au

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/rtl8812au/default.nix:46:5:
```
   |
46 |     license = licenses.gpl2;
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
5 |   version = "5.9.3.2.20210427";
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122188` at dc3f2f9e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.rtl8812au
- linuxPackages_hardkernel_4_14.rtl8812au
- linuxPackages_hardkernel_latest.rtl8812au
- linuxPackages_latest-libre.rtl8812au

  2 packages failed to build:

- linuxPackages_hardened.rtl8812au <https://gist.github.com/9a703de3cb196517972267866c1f7811>
- linuxPackages_latest_hardened.rtl8812au <https://gist.github.com/940650ac2dbd5ba91a002ba09f6ed48d>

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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
