From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flutter: Move artifact installation logic to the wrapper
Date: Sat, 13 May 2023 14:02:23 +0000
Message-ID: <231675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231675
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

this PR moves the artifacts installation logic to the wrapper, rather than the unwrapped flutter.
This way users will be able to easily decide which parts of flutter they want to install, and `supportsLinuxDesktop` will not only be for dependencies, but also for artifacts.

Previously, to wrap flutter without android artifacts, you'd had to do this:
```nix
pkgs.flutterPackages.wrapFlutter (let
  inherit (pkgs) lib stdenv;
in
  pkgs.flutter-unwrapped.override {
    includedEngineArtifacts = {
      common = [
        "flutter_patched_sdk"
        "flutter_patched_sdk_product"
      ];
      platform = {
        android = {};
        linux =
          lib.optionals stdenv.hostPlatform.isLinux
          (lib.genAttrs ((lib.optional stdenv.hostPlatform.isx86_64 "x64") ++ (lib.optional stdenv.hostPlatform.isAarch64 "arm64"))
            (architecture: ["debug" "profile" "release"]));
      };
    };
  })
```
now it is as simple as:
```nix
pkgs.flutter.override {
  supportsAndroid = false;
  supportsLinuxDesktop = true; # true by default
}
```
And still allows greater control over the artifacts if needed:
```nix
pkgs.flutter.override {
  includedEngineArtifacts = let
    inherit (pkgs) lib stdenv;
  in {
    common = [ "flutter_patched_sdk_product" ];
    platform.linux = lib.optionals stdenv.hostPlatform.isLinux
      (lib.genAttrs ((lib.optional stdenv.hostPlatform.isx86_64 "x64") ++ (lib.optional stdenv.hostPlatform.isAarch64 "arm64"))
        (architecture: [ "release" ]));
  };
}
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231675
base-commit: e68bb9dc1eb47aa0b09e06f20b60bda8864d2d09
