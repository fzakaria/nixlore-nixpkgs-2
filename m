From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bintools-wrapper: fix dynamic linker for powerpc64 big-endian
Date: Mon, 07 Aug 2023 07:42:23 +0000
Message-ID: <247682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247682
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This fixes #245162.

I also tested this change in the same file:
```diff
    dynamicLinker =
-     /**/ if sharedLibraryLoader == null then ""
+     /**/ if sharedLibraryLoader == null then null
...
-     else "";
+     else null;
```
Which is a partial revert of 238a6053c43f7ac2e3dcc3d3c7f29f1e0c0be589, which worked, but I don't know the use behind that change (@Artturin) so I'm just proposing this quick fix.

Here's the test file I'm using:
```nix
let
  nixpkgs = ./.;

  pkgs = import nixpkgs {};
  inherit (pkgs) lib;

  crossSystem = lib.systems.examples.ppc64;

  pkgsCross = import nixpkgs {
    inherit crossSystem;
  };

  inherit (pkgsCross) hello;
  emulator = (lib.systems.elaborate crossSystem).emulator pkgs;
in
  pkgs.runCommand "test-cross" {} ''
    ${emulator} ${hello}/bin/hello | tee $out
  ''
```
## Things done

- Built on platform(s)
  - [x] cross x86_64-linux -> ppc64
  - [x] cross x86_64-linux -> powernv
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247682
base-commit: 9a70b1e242053ba9e3480ed7dc795917a7b1f631
