From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] faraday-agent-dispatcher: 2.4.0 -> 2.6.2
Date: Sat, 19 Aug 2023 05:44:56 +0000
Message-ID: <250110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250110
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I am not sure why, but the current version is [failing to build](https://hydra.nixos.org/build/231864786/nixlog/1) with test failures after Python bootstrapping changes I've made:
```
FAILED tests/unittests/test_config_wizard.py::test_new_config[no .ini-Basic Repo Executors input] - AssertionError: assert set() == {'ex1'}
FAILED tests/unittests/test_config_wizard.py::test_new_config[0.1.ini-Basic Repo Executors input] - AssertionError: assert {'unnamed_executor'} == {'ex1', 'unnamed_executor'}
FAILED tests/unittests/test_config_wizard.py::test_new_config[1.0.ini-Basic Repo Executors input] - AssertionError: assert {'test', 'test2'} == {'ex1', 'test', 'test2'}
FAILED tests/unittests/test_config_wizard.py::test_new_config[1.2.ini-Basic Repo Executors input] - AssertionError: assert {'test', 'test2', 'test3'} == {'ex1', 'test...st2', ...
FAILED tests/unittests/test_config_wizard.py::test_new_config[1.5.ini-Basic Repo Executors input] - AssertionError: assert {'test', 'test2', 'test3'} == {'ex1', 'test...st2', ...
```
However, everything starts to pass once we update to the latest version, so let's try that! The new version also revealed that `pytenable`'s dependencies were not being properly propagated.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/250110
base-commit: 50a4d6349c0e6a3610608f23bd66b2d0aaa47d2f
