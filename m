From: "Hal223" <Hal223@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fresh-editor: 0.5.4 -> 0.5.11
Date: Sun, 13 Dec 2026 09:50:21 +0000
Message-ID: <601763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601763
X-GitHub-Login: Hal223
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213095021.JGXOqN5r0DpM4dNQCkPjeKtMalFwkLYiMqLKkN8zeWk@z>

Updating Fresh from 0.5.4 to 0.5.11

Change log: 
- https://github.com/sinelaw/fresh/releases/tag/v0.5.11
- https://github.com/sinelaw/fresh/releases/tag/v0.5.10
- https://github.com/sinelaw/fresh/releases/tag/v0.5.9
- https://github.com/sinelaw/fresh/releases/tag/v0.5.8
- https://github.com/sinelaw/fresh/releases/tag/v0.5.7

## AI disclosure 
Claude Code (Claude Opus 5.5) was used in assisting tracing testing errors, proposing fixes, and double checking that I am following within the community guidelines 

## Things done

Test changes needed for the new release:
- Tests call `setsid` , added `util-linux` to `nativeCheckInputs` 
- A test checks the update cache is not under the temp dir, `preCheck` sets a writable `HOME` and a separate `TMPDIR` to account for this
- skipped tests that spawn `sh` through a PTY or use `#!/usr/bin/env`, which the
  sandbox can not provide
- getting intermittent results, 2/5 identical builds failed due to `crash_during_an_in_place_write_keeps_the_unsaved_work` skipped this
- appended new `plugins::embedded::tests` skips, previous change added this due to import paths issues

Testing the application:
- basic functionality:navigation, editing, saving, shortcuts, and syntax highlighting
- plugin support: since most plugin tests are skipped , ran git find file and git grep using fresh's command-palette, plugins did appear in a new cache folder with logs of calling, reran build with `--noplugins` as a controll 


- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601763
base-commit: 680d86be3d1b9765fff6f267a3356a8cdba58fbe
