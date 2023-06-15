From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pharo: old -> 10.0.5
Date: Thu, 15 Jun 2023 09:52:09 +0000
Message-ID: <237892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The Pharo packages were waaaaay outdated (~10 years old). This is a first attempt to update the packages.

 - [ ] Pharo launcher: the launcher has been deleted from the repo, but hasn't been updated, because the version previously packaged is not compatible with the newly packaged Pharo (at least, I haven't been able to make it work)
 - [ ] Pharo VMs:
   - [X] Spur 64: this has been packaged to version 10.0.5 (which is the latest version available, not to be confused with the version of the Pharo image).
   - [ ] Spur 32: this hasn't been packaged; it *shouldn't* be hard (just changing the source url and the checksum), but it hasn't been done.
   - [X] Cog 32: this is obsolete, so it has been entirely removed.

For this reason, the availability of the Pharo packaged has regressed (only linux x86_64 is supported in this PR).

While this builds and works, any attempt at using Cairo will throw an exception. This should be fixed.

**Important**: the previous maintainer has been removed from the maintainer list, since this packaged was clearly not maintained anymore.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237892
base-commit: 20d9d989fd92c9615c113c7fced10cee2e775982
