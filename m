From: "christian-burger" <christian-burger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doc: merging and updating information on how to contribute
Date: Sat, 25 Jun 2022 21:01:02 +0000
Message-ID: <179090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179090
X-GitHub-Login: christian-burger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged two chapters about contributing to the NixOS documentation: 69. and 72.
And updated the instructions to incorporate the ongoing switch to CommonMark.

While editing some information to the NixOS documentation for PR of mine, I figured, that the actual instructions on how to contribute to the documentation could use an update. Seeing that the backend of the manual is getting an overhaul, I tried to incorporate that as good as possible — I glanced over RFC 0072 and the [related project](https://github.com/NixOS/nixpkgs/projects/37), amongst other things.

There were two chapters on adding information to the documentation: "69. Writing NixOS Documentation" (a pretty old chapter) and "72. Contributing to this manual" (a more recent one). I decided to keep the latter and merge still relevant information (some guidelines) from the former into the latter. The appendicies in the TOC were a bit mixed up, I corrected that as well.

###### Description of changes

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] ran `nix-build nixos/release.nix -A manual.x86_64-linux` successfully and reviewed change in `result/`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179090
base-commit: 20390cad8a470ba2fffe95524db0a308384f70c0
