From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Thu, 03 Aug 2023 07:10:59 +0000
Message-ID: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Resolves https://github.com/NixOS/nixpkgs/issues/173261

This PR will hopefully fix three issues with nixos/mandoc:

#### 1. adding another language path to manPath can cause system fail to deploy.

For example, I've attempted to add `share/man/zh_CN` to [documentation.man.mandoc.manPath](https://search.nixos.org/options?channel=unstable&show=documentation.man.mandoc.manPath&from=0&size=50&sort=relevance&type=packages&query=mandoc) and enable [documentation.man.generateCaches](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=documentation.man), but then I get this:
```
error: builder for '/nix/store/<hash>-user-environment.drv' failed with exit code 5;
       last 2 log lines:

/nix/store/<hash>-user-environment/share/man/zh_CN: realpath: No such file or directory
       For full logs, run 'nix log /nix/store/<hash>.drv'.

error: 1 dependencies of derivation '/nix/store/<hash>-nixos-system-Aleksana-Laptop-23.11.20230801.<hash>.drv' failed to build
```
Because makewhatis is getting a non-existent directory. It can exit without error when the directory is empty, but cannot when it doesn't even exist.

#### 2. mandoc ignores manpath in /etc/man.conf when MANPATH is set.

This makes it hard to create mandoc module in Home Manager. If we set MANPATH directly, mandoc can't get system wide manpages, so we have to parse that file beforehand, but Home Manager doesn't seem to allow calling scripts in user profiles (And even if it's possible, it's a rather dirty approach).

#### 3. manpages installed in nix profiles are ignored.

Also see https://github.com/NixOS/nixpkgs/issues/173261

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246923
base-commit: eb95ddc47bc00d39d69936ba20708d77aeeeb7c0
