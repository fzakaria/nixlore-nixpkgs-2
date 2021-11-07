From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Sun, 07 Nov 2021 19:58:09 +0000
Message-ID: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The initial aim was to get rid of the big `yarn.lock` files that we still have to vendor because upstream has inconsistent lockfiles checked in, for example in hedgedoc. I would much rather have only a patch than the whole lockfile.

While looking into how we could inherit `src` and `patches` to `mkYarnModules`, I noticed that `mkYarnModules` doesn't have a `src` parameter at all, so using patches with it would be difficult.

I also noticed that that a dozend packages don't use mkYarnPackage, but instead run `yarn install` in the main derivation.
All of this inspired me to create a setup hook that uses an offlineCache produced by either yarn2nix or fetchYarnDeps to run `yarn install` and create a node_modules folder in the main derivation. This has many advantages:
- eliminates one intermediate derivation, saving store space
- allows for much better support for patching `yarn.lock`
- better support for `path:` dependencies when they are included in src
- makes the node_modules folder writable, removing the need to create a writable copy in the working directory
- Can remove duplicated code in GitLab, schildichat-*, etc. by using the setup hook
- This gets rid of a lot of complicated logic like `pkgConfig`, which we only use twice in nixpkgs and which can easily be replaced

Potential disadvantages:
- `yarn install` is run each time the package changes, even if the lock file stays the same => I don't think this is a big disadvantage, because yarn install is quite fast
- Some of the advanced features of yarn2nix might not work properly without the complicated logic => I don't think that many people used it, or that it would be hard to replace with custom postConfigure hooks

All packages currently using mkYarnModules (not mkYarnPackage, I count 4 packages) would have to switch to the new yarnSetupHook.

Please tell me what you think about this direction in general.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145004
base-commit: f5a78628ac672126b0473ba86d4be35463cf87fd
