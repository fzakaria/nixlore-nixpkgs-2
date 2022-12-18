From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apktool fails to build due to androidenv/build-tools failing
Date: Sun, 18 Dec 2022 09:12:33 +0000
Message-ID: <206678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206678
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p apktool --show-trace` on NixOS 22.11 as of 2022-12-18.

### Build log
```
error: Function called without required argument "os" at /nix/store/65n9x4ipihlbrw9wakl43jhf80012rhv-nixos-22.11/nixos/pkgs/development/mobile/androidenv/build-tools.nix:1, did you mean "es", "o" or "oh"?

       … while evaluating 'callPackageWith'

       at /nix/store/65n9x4ipihlbrw9wakl43jhf80012rhv-nixos-22.11/nixos/lib/customisation.nix:120:35:

          119|   */
          120|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          121|     let

       … from call site

       at /nix/store/65n9x4ipihlbrw9wakl43jhf80012rhv-nixos-22.11/nixos/pkgs/development/mobile/androidenv/compose-android-packages.nix:125:5:

          124|   build-tools = map (version:
          125|     callPackage ./build-tools.nix {
             |     ^
          126|       inherit deployAndroidPackage;

       … while evaluating anonymous lambda

       at /nix/store/65n9x4ipihlbrw9wakl43jhf80012rhv-nixos-22.11/nixos/pkgs/development/mobile/androidenv/compose-android-packages.nix:124:22:

          123|
          124|   build-tools = map (version:
             |                      ^
          125|     callPackage ./build-tools.nix {

       … from call site

       … while evaluating the attribute 'installPhase' of the derivation 'apktool-2.6.1'

       at /nix/store/65n9x4ipihlbrw9wakl43jhf80012rhv-nixos-22.11/nixos/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'shell'

       at /nix/store/65n9x4ipihlbrw9wakl43jhf80012rhv-nixos-22.11/nixos/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let
```

### Additional context

This package was not broken in NixOS 22.11 on December 3.

### Notify maintainers

@offlinehacker 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.740.7a6a010c3a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - channels(erdnaxe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206678
