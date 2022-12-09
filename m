From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Fri, 09 Dec 2022 22:10:04 +0000
Message-ID: <205376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`libax25` is an AX.25 library for hamradio applications that provides a set of functions making it easier to write hamradio programs. Adding `libax25` so that more ham related pkgs that depend on this library can be added to nixpkgs: `ax25call`, `pat`, etc. A couple of things to note:
 - The home for this repo was recently moved from http://linux-ax25.org to https://linux-ax25.in-berlin.de/
 - The kernel module `AX25` needs to be installed into the kernel to use this library (example: https://github.com/sarcasticadmin/ham-overlay/blob/master/iso.nix#L16)
 - There was a new grant given to revamp the ax.25 stack in the linux kernel (12/2021): https://www.ampr.org/apply/grants/2021-grants/grant-fixing-the-linux-kernel-ax-25/

Originally tested an overlay of mine: https://github.com/sarcasticadmin/ham-overlay/blob/master/pkgs/libax25/default.nix

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

CC: @pkharvey

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205376
base-commit: 339063a22409514cb2baea677b329e618faa6a08
