From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildYarnPackage: init
Date: Sun, 15 Jan 2023 03:17:47 +0000
Message-ID: <210814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210814
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`buildYarnPackage` builds off of the work that Yureka did on `fetchYarnDeps`, as well as my work on `buildNpmPackage`, providing a common interface and set of hooks for Node-based projects. This was the main thing preventing towards the coordinated effort to migrate away from the node2nix-generated `nodePackages` set, as a lot of packages use Yarn.

As for why this is better than the current Yarn tooling in Nixpkgs: `mkYarnPackage` tries to do way too much by comparison, leading to breakages. This also allows us to get rid of a lot of the code duplication surrounding Yarn packages that don't currently use `mkYarnPackage`, as they all contain the same set of commands (all of which are ran in the new Yarn config hook).

The main blocker is docs -- these were kind of cobbled together. I'm not really sure how to handle the whole "only `yarn install` gets its own set of flags, all the others are `npm...`" thing, maybe I should just... explicitly state it? Is there a better way to explain it other than just saying a) what the gotcha is, and b) why it's done? Everything else should be fine, and ready to test.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210814
base-commit: c35589639d44eae6adf62e21133e74e0ce09cad2
