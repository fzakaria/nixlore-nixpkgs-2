From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.django-cachalot: pass pytest -o options as single arguments
Date: Sun, 13 Dec 2026 04:47:51 +0000
Message-ID: <601675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601675
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytestFlags` holds `"-o python_files=*.py"` and `"-o collect_imported_tests=false"`.  Since buildPythonPackage defaults to `__structuredAttrs = true` (a8383b633210, #554025), pytestCheckHook passes each list element as one argument.  pytest then reads the option as ` python_files=*.py` with a leading space, warns `Unknown config option:  python_files` and ignores it.  The test modules in `cachalot/tests` (`api.py`, `read.py`, `write.py`, ...) do not match the default `test_*.py`, so 1 test is collected.

This writes each option as `-oname=value`, one argument that pytest parses.

Before (x86_64-linux, local build with the old flags):
```
pytest flags: ... -o\ python_files=\*.py -o\ collect_imported_tests=false cachalot/tests cachalot/admin_tests
PytestConfigWarning: Unknown config option:  python_files
PytestConfigWarning: Unknown config option:  collect_imported_tests
======================== 1 passed, 4 warnings in 0.76s =========================
```
After:
```
pytest flags: ... -opython_files=\*.py -ocollect_imported_tests=false cachalot/tests cachalot/admin_tests
========= 174 passed, 23 skipped, 2 deselected, 14 warnings in 50.34s ==========
```
Rebuilds `python3Packages.django-cachalot` and `paperless-ngx`.

Sandbox builds on GitHub runners, Nixpkgs 478c8314389e without (before) and with (after) this commit, x86_64-linux and aarch64-linux:
```
before: 1 passed, 4 warnings; 2 x Unknown config option
after:  174 passed, 23 skipped, 2 deselected, 14 warnings; no Unknown config option
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601675
base-commit: f1de6680b58ec739729195e0c0e734a9d597b56c
