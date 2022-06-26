From: "chrbauer" <chrbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc: build for cross ghc (target aarch64-android) fails
Date: Sun, 26 Jun 2022 19:35:49 +0000
Message-ID: <179244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179244
X-GitHub-Login: chrbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-shell -p pkgsCross.aarch64-android-prebuilt.haskell.packages.ghc8107.ghc
```
### Build log
```
error: attribute 'targetPrefix' missing

       at /nix/store/djjif9r889r2mgcqj0jmri74kmj1hifm-nixos-22.05/nixos/pkgs/development/compilers/ghc/8.10.7.nix:245:46:

          244|     export READELF="${targetCC.bintools.bintools}/bin/${targetCC.bintools.targetPrefix}readelf"
          245|     export STRIP="${bintoolsFor.strip}/bin/${bintoolsFor.strip.targetPrefix}strip"
             |                                              ^
          246|   '' + lib.optionalString (stdenv.targetPlatform.linker == "cctools") ''
(use '--show-trace' to show detailed location information)
```
### Additional context
I try to use this for reflex platform to build an android app with ghc.

### Notify maintainers

[https://github.com/chrbauer/nixpkgs/tree/fix-build-ghc-8-10-7]

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.1191.ccf8bdf7262`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - channels(fridolin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179244
