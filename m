From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue with qtbase build on darwin-aarch64
Date: Sun, 07 Aug 2022 08:36:11 +0000
Message-ID: <185521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185521
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get an computer with M1 or M1 Pro processor running macOS 12.1 (21C52).
2. Clone and checkout nixpkgs repo to commit [9cc292055888b2f8eb75f99b70cf17c3334b33a6](https://github.com/NixOS/nixpkgs/commit/9cc292055888b2f8eb75f99b70cf17c3334b33a6): `git clone https://github.com/NixOS/nixpkgs.git && cd nixpkgs && git checkout 9cc292055888b2f8eb75f99b70cf17c3334b33a6`
3. Try to build qt515.qtbase: `nix-build . -A qt515.qtbase`

### Build log
```
$ nix-build . -A qt515.qtbase
...
Info: creating stash file /private/tmp/nix-build-qtbase-5.15.5.drv-0/qtbase-aa0c6db/.qmake.stash

This is the Qt Open Source Edition.

You have already accepted the terms of the Open Source license.

Running configuration tests...
Checking for valid makespec...
+ cd /private/tmp/nix-build-qtbase-5.15.5.drv-0/qtbase-aa0c6db/config.tests/verifyspec && /private/tmp/nix-build-qtbase-5.15.5.drv-0/qtbase-aa0c6db/bin/qmake "CONFIG -= qt debug_and_release app_bundle lib_bundle" "CONFIG += shared warn_off console single_arch" 'QMAKE_LIBDIR += /nix/store/2vqnznl1g1rqyd8ykn8wi8fr0gnf3zbd-icu4c-71.1/lib /nix/store/ss4w663d9hbwgpzmahjqnlbb4gx4g9ki-zlib-1.2.12/lib /nix/store/6151a7yq7y1kjbx51393x4az8zgcarr5-libjpeg-turbo-2.1.3/lib /nix/store/hj61dny1m2jgx6jghkkzxrbkyfqiyaxg-harfbuzz-5.0.1/lib /nix/store/f6rqri950vqprx12r5hjaygl2v1rkcfb-openssl-1.1.1q/lib' 'INCLUDEPATH += /nix/store/nrin3fyjzkmcla564fyz3h34g6whiyda-icu4c-71.1-dev/include /nix/store/bcdz80y5yq07iqsryl13b1gcln2lx520-zlib-1.2.12-dev/include /nix/store/q32812kghzf12fiffj6f86ah5b3a1l1i-libjpeg-turbo-2.1.3-dev/include /nix/store/q624s85krnd94j8whrf58gz4k0hix30g-harfbuzz-5.0.1-dev/include /nix/store/d22k3pcix4js8hs5zg4qdpn3dg36psql-openssl-1.1.1q-dev/include' /private/tmp/nix-build-qtbase-5.15.5.drv-0/qtbase-aa0c6db/config.tests/verifyspec
> Info: creating stash file /private/tmp/nix-build-qtbase-5.15.5.drv-0/qtbase-aa0c6db/config.tests/.qmake.stash
+ cd /private/tmp/nix-build-qtbase-5.15.5.drv-0/qtbase-aa0c6db/config.tests/verifyspec && MAKEFLAGS= /nix/store/da86m71jmmjw31xflgn53pqszhr4zxl8-gnumake-4.3/bin/make
> The macosx platform SDK has been changed from version  to version 12.1.
> This requires a fresh build of your project. Please wipe the build directory
> including the qmake cache in /private/tmp/nix-build-qtbase-5.15.5.drv-0/qtbase-aa0c6db/config.tests/.qmake.stash
> /private/tmp/nix-build-qtbase-5.15.5.drv-0/qtbase-aa0c6db/mkspecs/features/mac/sdk.mk:24: *** ^.  Stop.
Note: -docdir is not a subdirectory of -prefix.
Note: -plugindir is not a subdirectory of -prefix.
Note: -qmldir is not a subdirectory of -prefix.

ERROR: Cannot compile a minimal program. The toolchain or QMakeSpec is broken.
```

### Additional context
It seems that [9cc292055888b2f8eb75f99b70cf17c3334b33a6](https://github.com/NixOS/nixpkgs/commit/9cc292055888b2f8eb75f99b70cf17c3334b33a6) broke build (at least for me). The main issue is that in this commit we remove from [0001-qtbase-mkspecs-mac.patch](https://github.com/NixOS/nixpkgs/commit/9cc292055888b2f8eb75f99b70cf17c3334b33a6#diff-68cb3a7bf1866113965e18e52ec83dcdf300a5f0c66caebf63774082c9129fda) `mkspecs/features/mac/sdk.mk` file removal. But I don't understand why it builds for some people and didn't for others.

### Notify maintainers
@veprbl

### Metadata

```console
[zaripov-kamil@zaripov-kamil-x:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixpkgs"`
 - channels(zaripov-kamil): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185521
