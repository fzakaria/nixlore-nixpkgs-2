From: "marksisson" <marksisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: on Darwin build machine, cross compiling to iOS simulator host fails with infinite recursion
Date: Mon, 13 Jun 2022 18:40:18 +0000
Message-ID: <177557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177557
X-GitHub-Login: marksisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. On Darwin build machine
2. nix build "nixpkgs#pkgsCross.iphone64-simulator.hello" --show-trace

### Build log
```
error: infinite recursion encountered

       at /nix/store/i7zyzkinh6vi3h4xbjq67qwf8974z0yi-source/pkgs/stdenv/generic/make-derivation.nix:295:14:

          294|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          295|       inherit stdenv;
             |              ^
          296|

       … while evaluating the attribute 'stdenv' of the derivation 'MacOS_SDK-x86_64-apple-ios-10.12'

       at /nix/store/i7zyzkinh6vi3h4xbjq67qwf8974z0yi-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'disallowedRequisites' of the derivation 'apple-framework-CoreFoundation-x86_64-apple-ios'

       at /nix/store/i7zyzkinh6vi3h4xbjq67qwf8974z0yi-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'defaultBuildInputs' of the derivation 'stdenv-darwin'

       at /nix/store/i7zyzkinh6vi3h4xbjq67qwf8974z0yi-source/pkgs/stdenv/generic/default.nix:99:14:

           98|     // {
           99|       inherit name;
             |              ^
          100|

       … while evaluating the attribute 'stdenv' of the derivation 'hello-x86_64-apple-ios-2.12'

       at /nix/store/i7zyzkinh6vi3h4xbjq67qwf8974z0yi-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let
```

### Additional context
On macOS trying to build binary for iOS simulator

### Notify maintainers
@matthewbauer @Ericson2314 @sternenseemann 

### Metadata
```console
[user@system:~]$ nix flake metadata nixpkgs
Resolved URL:  github:NixOS/nixpkgs/nixpkgs-unstable
Locked URL:    github:NixOS/nixpkgs/e1a1cfb56504d1b82a3953bfb0632b37a1ca8d30
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/i7zyzkinh6vi3h4xbjq67qwf8974z0yi-source
Revision:      e1a1cfb56504d1b82a3953bfb0632b37a1ca8d30
Last modified: 2022-06-13 07:12:14

[user@system:~]$ export NIX_PATH="nixpkgs=/nix/store/i7zyzkinh6vi3h4xbjq67qwf8974z0yi-source"

[user@system:~]$ nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.0.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(marksisson): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/i7zyzkinh6vi3h4xbjq67qwf8974z0yi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177557
