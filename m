From: "nankeen" <nankeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pyinfra: 3.9.2 -> 3.11.3, add pyinfra-testing
Date: Tue, 04 Aug 2026 23:50:33 +0000
Message-ID: <549338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338
X-GitHub-Login: nankeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260804235033.9LmVgVie5EXyoKutuUafTK1pClXdPzglj51wHsmwENw@z>

Update pyinfra to 3.11.3 ([changelog](https://github.com/pyinfra-dev/pyinfra/blob/v3.11.3/CHANGELOG.md)).

Highlights: lots of security fixes in user input quoting, a new `@fake` no-op execution connector, `--exclude` CLI argument to restrict target hosts, SSH fixes for ED25519-SK (FIDO2) keys, and the pathlib refactor.

The 3.11 release replaces Click with Cyclopts and Rich for the CLI. The aarch64-darwin Python 3.14 build passed its package checks (2291 passed, 14 skipped, 23 deselected).

The 3.10 release migrated pyinfra's facts/operations test suite onto the new [pyinfra-testing](https://github.com/pyinfra-dev/pyinfra-testing) harness (upstream [#1878](https://github.com/pyinfra-dev/pyinfra/pull/1878)), so we add it as a new Python package:

- **pyinfra-testing 0.2.1** - follows the existing `pyinfra-testgen` package with `doCheck = false` because the sdist ships no tests and its test suite imports pyinfra itself (which would create a check-time cycle between pyinfra and pyinfra-testing).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549338
base-commit: 3e649b4c5e97aecccde2642f202b0914528b4f1d
