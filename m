From: "OliverEvans96" <OliverEvans96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust-analyzer: 2022-04-11 -> 2022-05-02
Date: Tue, 03 May 2022 23:39:07 +0000
Message-ID: <171464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171464
X-GitHub-Login: OliverEvans96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I was experiencing the inverse of this issue: https://github.com/emacs-lsp/lsp-mode/issues/3470

My emacs lsp-mode was ahead of the rust-analyzer in nixpkgs. The [relevant rust-analyzer change](https://github.com/rust-lang/rust-analyzer/pull/11935) ironically happened [just two commits](https://github.com/rust-lang/rust-analyzer/commits/7a564af9895e1280a4b295239eecc9fa1ebcaa55) after the tag currently in nixpkgs (2022-04-11), so it's not included.

I performed the package update using `./update.sh` in the rust-analyzer directory (although I set the version by hand because `jq` was generating an error trying to determine it automatically).

I haven't tested extensively, but the updated version works with the updated version of lsp-mode, and inlay hints appear as expected  on NixOS :+1:

###### Things done

- Built on platform(s)
  - [X] x86_64-linux (NixOS)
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171464
base-commit: 585c1f2b8e5fd725672c063a79bb234a95577755
