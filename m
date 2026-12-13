From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.shiny: pass pytest -o options as single arguments
Date: Sun, 13 Dec 2026 04:50:54 +0000
Message-ID: <601678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytestFlags` holds `"-o asyncio_mode=auto"` and `"-o asyncio_default_fixture_loop_scope=function"`, the workaround for <https://github.com/pytest-dev/pytest-asyncio/issues/924>.  Since buildPythonPackage defaults to `__structuredAttrs = true` (a8383b633210, #554025), pytestCheckHook passes each list element as one argument, and pytest reads the option names with a leading space, warns `Unknown config option` and ignores both.

This writes each option as `-oname=value`, one argument that pytest parses.

Before (x86_64-linux, local build with the old flags):
```
PytestConfigWarning: Unknown config option:  asyncio_default_fixture_loop_scope
PytestConfigWarning: Unknown config option:  asyncio_mode
================= 944 passed, 3 skipped, 45 warnings in 29.89s =================
```
After:
```
================= 944 passed, 3 skipped, 3 warnings in 23.90s ==================
```
The pass count is the same; the two options are applied now.  Rebuilds `python3Packages.shiny` and `python3Packages.great-tables`.

Sandbox builds on GitHub runners, Nixpkgs 478c8314389e without (before) and with (after) this commit, x86_64-linux and aarch64-linux:
```
before: 944 passed, 3 skipped, 9 warnings; 2 x Unknown config option
after:  944 passed, 3 skipped, 3 warnings; no Unknown config option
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601678
base-commit: f1de6680b58ec739729195e0c0e734a9d597b56c
