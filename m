From: "maxice8" <maxice8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] abuild: 3.7.0 -> 3.9.0
Date: Tue, 08 Mar 2022 03:03:29 +0000
Message-ID: <163248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163248
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

There is no changelog but the [commit log](https://gitlab.alpinelinux.org/alpine/abuild/-/commits/master) should be enough

most importantly this fixes a serious bug in `abuild checksum` that causes it to create a new `sha512sums=` entry instead of updating the already existing one.

see this [commit](https://gitlab.alpinelinux.org/alpine/aports/-/commit/e541d20d5e86dfd53f96e2f1c58359bd03c2570f) for an example.

###### Things done

1. updated version from `3.7.0` to `3.9.0`
2. updated `rev` to use `version` directly instead of `v${version}`
3. added `scdoc` to `nativeBuildInputs`
5. added `makeWrapper` to `nativeBuildInputs`
6. wrapped all shellscripts to add `apk-tools` to their `PATH`
7. added `perl` to `buildInputs` chained with `.withPackages` to get all the packages needed by the scripts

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163248
base-commit: 0e882f0d2bdc054aede0e552daa4fa384d24a873
