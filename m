From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] prnsd: init at 0.3.8
Date: Sun, 06 Dec 2026 20:45:43 +0000
Message-ID: <598453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598453
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206204543.vlkJ2YSDcAk6UpE7js_tfKJRZr3wMhanCFMnPQfrG7c@z>

## Description

Adds `prnsd` 0.3.8, the thin daemon host for the Personal Reticulum engine from [KenAKAFrosty/Prns](https://github.com/KenAKAFrosty/Prns).

The package builds the nested `prnsd` Cargo workspace with the feature set used by upstream's native release build (`tokio-host`, `observability`, and `tray`). `perl` is needed for `ring`'s perlasm build step. The release tarball does not include git metadata, so `PRNS_BUILD_COMMIT` is set to the commit tagged `v0.3.8`; upstream embeds it in generated node-page build identity text.

### Automation disclosure

Prepared with Devin (SWE-2.1). Both commits carry `Assisted-by: Devin (SWE-2.1)`. This is a draft pending review by the responsible human maintainer; it must not be marked ready until that review is complete.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - `prnsd --version` prints `prnsd 0.3.8`; `versionCheckHook` passes
    - upstream `cargo test` in the package check phase: 231 passed, 0 failed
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598453
base-commit: 95298fe40cdc412ed8e90e600ba8bfe6bdfc85d9
