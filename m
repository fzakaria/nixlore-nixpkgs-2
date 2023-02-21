From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Tue, 21 Feb 2023 04:37:58 +0000
Message-ID: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Added a pre-built Emscripten `SYSTEM` cache to the `emscripten` package
- Added `emscriptenFull` which additionally contains Emscripten `PORTS`
- Added `emscriptenNoCache` which requires setting `EM_CACHE` to use
- Add wrapped `emscriptenCC` and `emscriptenBintools`
- Added Emscripten to `lib/systems` and `pkgsCross`
- Moved the `xmlmirror` package from inside `top-level/emscripten-packages.nix` to `tools/text/xml`
- Removed custom `emscriptenPackages.json_c` and `emscriptenPackages.zlib`
- Removed `buildEmscriptenPackage`
- Added some `pkgsCross.emscripten` packages to `release-cross.nix`

Possibly fixes #28929 #141246 #136396. Improves the fix for #139943.

Tested with
```
$ nix-build --show-trace -E 'with import ./pkgs/top-level/release-cross.nix {}; builtins.mapAttrs (k: v: v."x86_64-linux") emscripten'
$ node result-3/bin/hello
Hello, world!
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217428
base-commit: 89036c30f6b5de6eb43b36e4e2fe0485136f3852
