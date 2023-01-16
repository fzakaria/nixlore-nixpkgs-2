From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnum4 blocks package build on armv7 architectures
Date: Mon, 16 Jan 2023 17:52:58 +0000
Message-ID: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package [gnum4](https://github.com/NixOS/nixpkgs/blob/8ff7b290e6dd47d7ed24c6d156ba60fc3c83f100/pkgs/development/tools/misc/gnum4/default.nix) prevents any package to be built on armv7.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Nix on a armv7 device
2. Try to install any package (`nix-shell -p hello` for example)

### Expected behavior
gnum4 should not error on build.

### Additional context
The bug seems to have been documented before [here since Dec 2021](https://discourse.nixos.org/t/nix-on-armv7l-fails-to-build-any-packge/16819/1).
It seems to be build as a dependency to `bash`
```console
[user@system:~]$ nix-shell -p hello
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/b2sa53m24vbl7qczp9m1h22gfm75p8g5-gnum4-1.4.19 --with-syscmd-shell=/nix/store/cvzil995dqk628n017d02s1zaa6fjh4i-bootstrap-tools/bin/bash
/nix/store/irpiwq1zc4m0gpjfn0jnk1n8d2wm6fb5-bootstrap-stage1-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
error: builder for '/nix/store/457iicmpyrcv6sd2wbhb2pfvxafadkbl-gnum4-1.4.19.drv' failed with exit code 126;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/mcayf992diwks293vs12iwx1ywgm4ijg-m4-1.4.19.tar.bz2
       > source root is m4-1.4.19
       > setting SOURCE_DATE_EPOCH to timestamp 1622228112 of file m4-1.4.19/ChangeLog
       > patching sources
       > configuring
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/b2sa53m24vbl7qczp9m1h22gfm75p8g5-gnum4-1.4.19 --with-syscmd-shell=/nix/store/cvzil995dqk628n017d02s1zaa6fjh4i-bootstrap-tools/bin/bash
       > /nix/store/irpiwq1zc4m0gpjfn0jnk1n8d2wm6fb5-bootstrap-stage1-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/457iicmpyrcv6sd2wbhb2pfvxafadkbl-gnum4-1.4.19.drv'.
error: 1 dependencies of derivation '/nix/store/7c7qzp7mpypjxsljzzcsd5xlvf0lp6ri-autoconf-2.71.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hyx4185clc6kglsmy4ssghm9rj32id4p-autoconf-2.71.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rq5aks4i8dwpfkjq70b7011j6a38qyr4-bison-3.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1s7r44p1r1z7m80x1yzvdzpr86ha79gw-gmp-with-cxx-6.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p9sk1b2acnbs4w7cvvrkznvx9bp569zn-gmp-with-cxx-stage3-6.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9hqjcgkwwkg9dam00p582clllbf2pw53-gmp-with-cxx-stage4-6.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jgivwjzx9brri58dpa5jmcxg0fbssbwk-bash-5.2-p15.drv' failed to build
error: build of '/nix/store/187bwmfgzjhfgyf27l7n2h58c84sd6jr-stdenv-linux.drv', '/nix/store/jgivwjzx9brri58dpa5jmcxg0fbssbwk-bash-5.2-p15.drv'
```
### Notify maintainers

@Artturin (you seem to be the last one to modify it)
@civodul
@volth
@KAction
@RasmusRendal
@SuperSandro2000
@edolstra

### Metadata
```console
attribute: gnum4
```
I wish I could run `nix-shell -p nix-info --run "nix-info -m"` but read the description.
```console
[user@system:~]$ uname -a"
Linux raspberrypi 5.15.61-v7+ #1579 SMP Fri Aug 26 11:10:59 BST 2022 armv7l GNU/Linux
```
nixpkgs commit : a21493d40d8e121bd3053e445e8c8e44ab66887f

nix version : 2.12.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211120
