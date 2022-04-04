From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Mon, 04 Apr 2022 18:51:51 +0000
Message-ID: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is to add YottaDB core engine, more info on: https://yottadb.com/ and https://gitlab.com/YottaDB.
There may be more packages in the future: Octo, AIM, various plugins, language bindings, etc.

###### Things done

Introducing a new package and a module required for YottaDB's correct operation.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux (not explicitly tested yet; the code should be supported on this platform however)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I have tested basic functionality, and I am currently using this package together with YDBRust language wrapper (https://gitlab.com/YottaDB/Lang/YDBRust) without any issues.

This is my first contribution to nixpkgs, so please let me know if you require any more work or changes. I've followed the contribution guide in terms of commit msgs, etc. but might have missed something.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167220
base-commit: 7e84a717046f866036c194b3b6b88b66ccb5716b
