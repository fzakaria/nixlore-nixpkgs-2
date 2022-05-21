From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbitcoin: fix gcc11 compilation by patch
Date: Sat, 21 May 2022 17:51:54 +0000
Message-ID: <173915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173915
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Compilation of libbitcoin fails since commit 52f8cf58a4504e5e219faebffa51033e400e3aec, found out by git bisect.
Compiler error message:
```
In file included from src/wallet/dictionary.cpp:19:
./include/bitcoin/bitcoin/wallet/dictionary.hpp:32:21: error: 'size_t' does not name a type
   32 | static BC_CONSTEXPR size_t dictionary_size = 2048;
      |                     ^~~~~~
./include/bitcoin/bitcoin/wallet/dictionary.hpp:25:1: note: 'size_t' is defined in header '<cstddef>'; did you forget to '#include <cstddef>'?
   24 | #include <bitcoin/bitcoin/compat.hpp>
  +++ |+#include <cstddef>
   25 |
./include/bitcoin/bitcoin/wallet/dictionary.hpp:40:33: error: 'dictionary_size' was not declared in this scope
   40 | typedef std::array<const char*, dictionary_size> dictionary;
      |                                 ^~~~~~~~~~~~~~~
./include/bitcoin/bitcoin/wallet/dictionary.hpp:40:48: error: template argument 2 is invalid
   40 | typedef std::array<const char*, dictionary_size> dictionary;
      |                                                ^
src/wallet/dictionary.cpp:2077:1: error: too many braces around scalar initializer for type 'const dictionary' {aka 'const int'}
 2077 | };
```
suggests adding `#include <cstddef>` to `./include/bitcoin/bitcoin/wallet/dictionary.hpp`. So i patched the file accordingly => build succeeds.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

ZHF: https://github.com/NixOS/nixpkgs/issues/172160

ping https://github.com/orgs/NixOS/teams/nixos-release-managers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173915
base-commit: 3acf859f74699397b1a11df51223e1af167c010c
