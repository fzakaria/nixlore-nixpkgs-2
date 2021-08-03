From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] update RaspberryPi related packages
Date: Tue, 03 Aug 2021 01:50:18 +0000
Message-ID: <132481.c891447137@nixpkgs.nixlore.dev>
In-Reply-To: <132481@nixpkgs.nixlore.dev>
References: <132481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132481#issuecomment-891447137
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132481` at 81adfb5f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- device-tree_rpi
- libraspberrypi
- raspberrypiWirelessFirmware
- raspberrypifw

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 132481` at 60a35dee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- linux_rpi4

  4 packages built successfully:

- libraspberrypi
- linux_rpi3
- raspberrypi-armstubs
- raspberrypiWirelessFirmware

  4 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix:46:16:
```
   |
46 |     homepage = https://github.com/raspberrypi/tools;
   |                ^
```
- warning: unused-argument

Unused argument: `cmake`.
Near pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cmake, pkg-config }:
  |                                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `pkg-config`.
Near pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix:1:40:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cmake, pkg-config }:
  |                                        ^
```
