From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3.pkgs.ruamel-base: add pythonNamespaces to remove nspkg.pth file
Date: Tue, 22 Aug 2023 20:14:41 +0000
Message-ID: <250830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250830
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The Python package ruamel-* [uses legacy namespace](https://sourceforge.net/p/ruamel-base/code/ci/default/tree/setup.py#l328) which produces `ruamel.*-1.0.0-py3.10-nspkg.pth` file. This causes wrapped python applications importting `ruamel.yaml` throw a `ModuleNotFoundError` when `$PYTHONPATH` is also set to contain ruamel packages. Although I don't understand the cause, this maybe related to
https://github.com/pypa/setuptools/discussions/3991.

For example, in a simple `devShell` with only [ansible-lint](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/admin/ansible/lint.nix) package, running `ansible-lint` command gives `ModuleNotFoundError: No module named 'ruamel.yaml'`. You can try it by running `nix develop github:KiruyaMomochi/nix-ruamel-lab` and then run `ansible-lint`.

This issue does not occurs with ruamel-yaml 0.17.21 ([update commit](https://github.com/NixOS/nixpkgs/commit/5330b05d9952aad7606d5c0658d65faf1955c659)), because both the ruamel-base and ruamel-yaml contains .pth file. The former .pth file is overridden by the latter.

This PR fixes the problem by adding `pythonNamespaces` to all ruamel-* packages. This triggers `pythonNamespacesHook`, so that [all the .pth files are removed](https://github.com/NixOS/nixpkgs/blob/05ba191efbec39d62027ba883cf220d33197de39/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh#L35) in these packages.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/250830
base-commit: 85731cde670ecd9a2ad02e77045071be8dea19dd
