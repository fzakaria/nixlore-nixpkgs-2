From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging-next] swift: bootstrap using system stdlib
Date: Sat, 21 Jan 2023 11:25:45 +0000
Message-ID: <211908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211908
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

After the merge of #189977, there were new failures on staging.

db57f8c is a straight revert of #207123. As discussed there, we determined the change did not have any effect, and in fact broke the Swift build, because there are now 2 copies of xpc in the search path.

927b2ce is a little meatier.

There are multiple bootstrapping modes for the Swift compiler. The official upstream Linux builds use `-DBOOTSTRAPPING_MODE=BOOTSTRAPPING`, which bootstraps compiler + stdlib, while the official Darwin builds use `-DBOOTSTRAPPING_MODE=BOOTSTRAPPING-WITH-HOSTLIBS`, which bootstraps compiler only. I had `BOOTSTRAPPING` working on Darwin before, but it myseriously broke.

The failure with `BOOTSTRAPPING` was that both the bootstrap `libswiftCore.dylib` and the system `/usr/lib/swift/libswiftCore.dylib` were being loaded at run-time, causing lots of warnings about duplicate ObjC classes, and eventually a segfault in the compiler itself. The system copy is not something we can easily eliminate; it's part of the stable macOS ABI, much like a system framework.

I've not been able to determine an exact cause why this started failing now, but regardless, we already had to patch the Swift build to make `BOOTSTRAPPING` work. It seems like it may not be supported on Darwin, so this change makes our build match upstream by using `BOOTSTRAPPING-WITH-HOSTLIBS`, which is probably for the better.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211908
base-commit: b2cf47927a44ee345f239bd68708ea9aa1d6b396
