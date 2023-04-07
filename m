From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] swift: 5.7.3 -> 5.8
Date: Fri, 07 Apr 2023 18:50:57 +0000
Message-ID: <225197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225197
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This also fixes the Linux build.

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- clipboard-jh
- hydrus
- hydrus.doc
- kakoune-cr
- mpc-qt
- scry

  69 packages built:

- ameba
- amqpcat
- ani-cli
- anki
- anki.dist
- anki.doc
- anki.man
- clang-tools_15
- clang_15
- cplay-ng
- cplay-ng.dist
- crystal (crystal_1_8)
- crystal.bin (crystal_1_8.bin)
- crystal.lib (crystal_1_8.lib)
- crystal2nix
- curseradio
- curseradio.dist
- dmlive
- ff2mpv
- icr
- invidious
- llvmPackages_15.clangNoLibc
- llvmPackages_15.clangNoLibcxx
- llvmPackages_15.clangUseLLVM
- llvmPackages_15.compiler-rt (llvmPackages_15.compiler-rt-libc)
- llvmPackages_15.compiler-rt.dev (llvmPackages_15.compiler-rt-libc.dev)
- llvmPackages_15.libcxx
- llvmPackages_15.libcxx.dev
- llvmPackages_15.stdenv (llvmPackages_15.libcxxStdenv)
- llvmPackages_15.libstdcxxClang
- llvmPackages_15.libunwind
- llvmPackages_15.libunwind.dev
- lucky-cli
- mnemosyne
- mnemosyne.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.man
- oq
- plex-media-player
- python310Packages.mpv
- python310Packages.mpv.dist
- python311Packages.mpv
- python311Packages.mpv.dist
- shards (shards_0_17)
- somafm-cli
- sourcekit-lsp
- subtitleedit
- swift
- swift.man
- swiftPackages.XCTest
- swiftPackages.clang
- swiftPackages.stdenv
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftPackages.swiftpm
- swiftPackages.xcbuild
- swiftpm2nix
- thicket
- wtwitch
- ytfzf

The rebuild on Darwin is a little larger primarily because of the compiler-rt fix, but it should be benign.

On x86_64-darwin, I didn't run a full build of all dependents, but `swift`, `sourcekit-lsp` and `mpv` build successfully. (The compiler-rt change only affects ARM.)

Similarly on x86_64-linux, I only built `swift` and `sourcekit-lsp`. (The compiler-rt change doesn't affect Linux.)

Regarding the failures above:

 - clipboard-jh: No previous Hydra build for Darwin. (Broken?) Failure seems unrelated.
 - hydrus: Strange intermittent dyld assertion failure in install tests. A rebuild _did_ succeed.
 - kakoune-cr: Also broken on master for Darwin.
 - mpc-qt: No previous Hydra build for Darwin. (Broken?) Failure seems unrelated.
 - scry: Also broken on master for Darwin.

So it looks like there are no new failures.

Fixes https://github.com/NixOS/nixpkgs/issues/229280

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225197
base-commit: 34966783042097b037f57c911290d6729fa75d0c
