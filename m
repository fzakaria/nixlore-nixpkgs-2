From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpp-utilities: 5.10.2 -> 5.10.3
Date: Thu, 13 May 2021 10:02:52 +0000
Message-ID: <122804.c840455731@nixpkgs.nixlore.dev>
In-Reply-To: <122804@nixpkgs.nixlore.dev>
References: <122804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122804#issuecomment-840455731
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122804` at a542ffb1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- cpp-utilities
- libsForQt5.qtutilities (libsForQt515.qtutilities ,plasma5Packages.qtutilities)
- libsForQt512.qtutilities
- libsForQt514.qtutilities
- syncthingtray
- syncthingtray-minimal
- tageditor

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/cpp-utilities/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/libraries/cpp-utilities/default.nix:23:3:
```
   |
23 |   checkFlagsArray = [ "LD_LIBRARY_PATH=$(PWD)" ];
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/cpp-utilities/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 122804` at a542ffb1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- cpp-utilities
- libsForQt5.qtutilities (libsForQt515.qtutilities ,plasma5Packages.qtutilities)
- libsForQt512.qtutilities
- libsForQt514.qtutilities
- syncthingtray
- syncthingtray-minimal
- tageditor
- tagparser

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/cpp-utilities/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/cpp-utilities/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/libraries/cpp-utilities/default.nix:23:3:
```
   |
23 |   checkFlagsArray = [ "LD_LIBRARY_PATH=$(PWD)" ];
   |   ^
```
