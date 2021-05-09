From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: 3.0.0 -> 3.0.1, mark broken for kernels < 4.19
Date: Sun, 09 May 2021 06:50:46 +0000
Message-ID: <122305.c835715398@nixpkgs.nixlore.dev>
In-Reply-To: <122305@nixpkgs.nixlore.dev>
References: <122305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122305#issuecomment-835715398
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122305` at 1b11cd81 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- linuxPackages-libre.openrazer
- linuxPackages_4_14.openrazer
- linuxPackages_4_4.openrazer
- linuxPackages_4_9.openrazer
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_latest-libre.openrazer

  14 packages built successfully:

- linuxPackages.openrazer (linuxPackages_5_10.openrazer)
- linuxPackages_4_19.openrazer
- linuxPackages_5_11.openrazer (linuxPackages_latest.openrazer)
- linuxPackages_5_4.openrazer
- linuxPackages_hardened.openrazer
- linuxPackages_latest_hardened.openrazer
- linuxPackages_lqx.openrazer
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_xanmod.openrazer
- linuxPackages_zen.openrazer
- openrazer-daemon (python38Packages.openrazer-daemon)
- python38Packages.openrazer
- python39Packages.openrazer
- python39Packages.openrazer-daemon

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/openrazer/driver.nix:13:3:
```
   |
13 |   name = "openrazer-${common.version}-${kernel.version}";
   |   ^
```
Near pkgs/development/python-modules/openrazer/common.nix:4:3:
```
  |
4 |   version = "3.0.1";
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/openrazer/driver.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122305` at 1b11cd81 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages-libre.openrazer
- linuxPackages_4_14.openrazer
- linuxPackages_4_4.openrazer
- linuxPackages_4_9.openrazer
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_latest-libre.openrazer
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_xanmod.openrazer

  12 packages built successfully:

- linuxPackages.openrazer (linuxPackages_5_10.openrazer)
- linuxPackages_4_19.openrazer
- linuxPackages_5_11.openrazer (linuxPackages_latest.openrazer)
- linuxPackages_5_4.openrazer
- linuxPackages_hardened.openrazer
- linuxPackages_latest_hardened.openrazer
- linuxPackages_lqx.openrazer
- linuxPackages_zen.openrazer
- openrazer-daemon (python38Packages.openrazer-daemon)
- python38Packages.openrazer
- python39Packages.openrazer
- python39Packages.openrazer-daemon

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/openrazer/driver.nix:13:3:
```
   |
13 |   name = "openrazer-${common.version}-${kernel.version}";
   |   ^
```
Near pkgs/development/python-modules/openrazer/common.nix:4:3:
```
  |
4 |   version = "3.0.1";
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/openrazer/driver.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
