From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ruby: refactor fetching patches
Date: Fri, 28 Oct 2022 10:15:11 +0000
Message-ID: <198249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198249
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: It seems like `readDir` causes the `rvm-patchsets` derivation to be
built during evaluation time. Here's an alternative without this problem https://github.com/NixOS/nixpkgs/pull/198898

Here's a proposal to allow `mkRuby` to build more versions of ruby instead
of only the latest patch. Feedback is appreciated :heart: 

###### Description of changes

This changes how patches are determined for ruby versions. Instead of
fetching the `head` patches for a `majMin` version, we fetch patches
specific to a `majMinTiny` version. At the current commit of
`rvm-patchsets` and current ruby versions, these are exactly the same
patches.

This doesn't change any behavior (same list of patches, same content),
but the checksum for the ruby artifacts changes. I think it's because
the patch files timestamps are different. The commit that actually changes
the checksum is 15e7e5f8cfa8eb043d727a2232b7f5616331e892.

Commit 6bdffe34fb17121ab2007b0ff4adebb42d75ffa3 breaks the build, even
though the final artifacts are exactly the same. It seems related to the
use of `readDir`, but I still don't understand the problem. I found some
more info in the wiki: https://nixos.wiki/wiki/Import_From_Derivation
which may be related.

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
- [x] Tested compilation of all ruby packages (and older versions)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/198249
base-commit: 4fce8949409b4eb6250edf612cf30ab9a94c0da6
