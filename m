From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 17 Jun 2022 18:18:02 +0000
Message-ID: <178052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds `polaris`, its sub-dependency `polaris-web`, and a nixos module to run it.

![image](https://user-images.githubusercontent.com/140964/174354226-04e7422f-8dc5-43e1-a4dc-3c05e873e9a3.png)

Polaris is a self-hosted music streaming server, with a web and android frontend. The web frontend is included in the official releases.
https://github.com/agersant/polaris

`polaris-web` lies in a separate github repository, and inspired by the packages `jellyfin` and `jellyfin-web` I chose to build `polaris-web` as a separate package.
`polaris-web` uses an odd versioning schema upstream: "build-X". I chose to reuse these tags. Official `polaris` releases (Github actions CI) automatically fetches and bundles the latest available version of `polaris-web`, however `polaris` has seen no new release since april 2021, while `polaris-web` has since had 5 version bumps. Currently I package the version of 'polaris-web' which is being bundled with the current `polaris` release on Github. Once I have properly tested the newer versions I might upgrade.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178052
base-commit: 42100e31bfa5ad169e7bc7356ad83fe9f817e34e
