From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/yggdrasil: fix configFile option
Date: Mon, 20 Feb 2023 21:33:17 +0000
Message-ID: <217366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217366
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This pull request mainly fixes the configFile option which currently is broken. It only works if the config file is world-readable, which is not recommended since it usually contains a private key. See also the [relevant commit message](https://github.com/NixOS/nixpkgs/pull/217366/commits/78ac8123569ae95e5967137d7fb97049b03ad69c).

This pull request also [applies nixpkgs-fmt](https://github.com/NixOS/nixpkgs/pull/217366/commits/9b2e2e8006fc478050f7e6fcd5797d38bd8e07f1) to the module and [corrects some outdated documentation](https://github.com/NixOS/nixpkgs/pull/217366/commits/8bc615d0e089f302f787a115f907105a367f0300). `LinkLocalTCPPort` does not exist anymore as a configuration option in current versions of Yggdrasil. Additionally, the pull request [adds support for HJSON](https://github.com/NixOS/nixpkgs/pull/217366/commits/cf8b1fb85ecf75b836b881dc5a50dd1f88926d2a) as a configuration file format, which is what Yggdrasil itself uses.

Given that the configFile option is broken and the documentation contains a factual error, I think this should be backported to NixOS 22.11.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217366
base-commit: 5ab8b5ae26e6a4b781bdebdfd131c054f0b96e70
