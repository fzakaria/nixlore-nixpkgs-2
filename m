From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg.xinit: fix cross-compiling
Date: Sat, 16 Oct 2021 19:36:18 +0000
Message-ID: <141903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141903
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Being able to build `pkgsCross.armv7l-hf-multiplatform.xorg.xinit`.
It currently fails due to being unable to find a working `cpp`.

Tested with this `xinit.nix`:
```nix
let pkgs = import ./. {
  overlays = [
    (final: super: {
      # A working armv7l cross-compiling configuration for mesa
      # Because the default mesa fails with:
      # meson.build:1708:2: ERROR: Problem encountered: The following drivers require LLVM:
      # Radv, RadeonSI, SWR, Lavapipe. One of these is enabled, but LLVM is disabled.
      mesa = super.mesa.override {
        driDrivers = [];
        eglPlatforms = ["x11"];
        enableGalliumNine = false;
        galliumDrivers = ["lima" "panfrost" "kmsro" "swrast"];
        vulkanDrivers = [];
      };
    })
  ];
};
in
pkgs.pkgsCross.armv7l-hf-multiplatform.xorg.xinit
```
`nix -L build -f xinit.nix`

###### Things done
- [X] Add `buildPackages.stdenv.cc` to `xinit`'s `depsBuildBuild` so that it can find a working `cpp`.

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141903
base-commit: 3ef1d2a9602c18f8742e1fb63d5ae9867092e3d6
