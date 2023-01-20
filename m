From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Fri, 20 Jan 2023 19:27:01 +0000
Message-ID: <211809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I'm sure some changes will be requested. But, this PR introduces a PoC change to the `sqitch` derivation that optionally bundles `sqitch` with a more powerful template library than comes by default. From https://sqitch.org/docs/manual/sqitch-add/#templates:
> If this is not sufficient for your needs, simply install [Template::Toolkit](https://metacpan.org/pod/Template%3A%3AToolkit) and all templates will be processed by its more comprehensive features. See the [complete Template Toolkit documentation](http://tt2.org/docs/manual/) for details, especially the [syntax docs](http://tt2.org/docs/manual/Syntax.html)

I thought it would be nice if `nixpkgs` users had the ability to optionally override the template library used by `sqitch` to opt-in to more powerful templates.

Please note that some of these changes are already present in https://github.com/NixOS/nixpkgs/pull/209174 but it's apparently not possible in GitHub to make my base branch in this repo correspond to the head branch of another PR in the same repo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211809
base-commit: d626a867fbd5c9755fae3901f712a54941c25891
