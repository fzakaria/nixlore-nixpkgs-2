From: "fkautz" <fkautz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.11] backport go 1.16.13 to stable to fix CVE-2021-44716 (old)
Date: Thu, 27 Jan 2022 02:03:13 +0000
Message-ID: <156935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156935
X-GitHub-Login: fkautz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed CVE-2021-44716 and other non-api breaking fixes.

(cherry picked from commit d50b6bff8956e674ff4091f2ff27e965c078b215)

###### Motivation for this change
Go 1.16.12 fixed https://nvd.nist.gov/vuln/detail/CVE-2021-44716
Go 1.16.13 fixed other internal issues including:
* x/net/http2: http.Server.WriteTimeout does not fire if the http2 stream's window is out of space. [1.16 backport]
* cmd/link: does not set section type of .init_array correctly [1.16 backport] (was breaking lld support)

###### Things done
Bumps the golang 1.16 version to the latest stable release (1.16.13).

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156935
base-commit: 6c4b9f1a2fd761e2d384ef86cff0d208ca27fdca
