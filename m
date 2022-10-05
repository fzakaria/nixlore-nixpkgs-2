From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Update mdbook in packages for Rust 1.64 compatibility
Date: Wed, 05 Oct 2022 22:56:31 +0000
Message-ID: <194665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194665
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updates several packages on `staging-next` to use the latest version of `mdbook` (version 0.4.21) so that they compile on Rust 1.64. Related to https://github.com/NixOS/nixpkgs/pull/193494#issuecomment-1265703414.

For context, I am linking the PRs and issues opened upstream. In the future, perhaps the patches can be cleaned up when new releases occur:

- https://github.com/tommilligan/mdbook-admonish/pull/33
- https://github.com/dylanowen/mdbook-graphviz/issues/40
- https://github.com/lzanini/mdbook-katex/pull/35
- https://github.com/vv9k/mdbook-man/pull/3
- https://github.com/badboy/mdbook-mermaid/pull/23
- https://github.com/badboy/mdbook-open-on-gh/pull/7
- https://github.com/HollowMan6/mdbook-pdf/issues/4
- https://github.com/sytsereitsma/mdbook-plantuml/pull/60
- https://github.com/mdzk-rs/mdzk/issues/106

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194665
base-commit: 75591a10daad0e905ca015965949c1188e66229c
