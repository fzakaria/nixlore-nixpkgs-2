From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 24 Jul 2023 21:19:51 +0000
Message-ID: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

For [RFC 140](https://github.com/NixOS/rfcs/pull/140) (implementation [part 1](https://github.com/NixOS/nixpkgs/pull/237439)) I want to update documentation on how to contribute packages, see [here](https://github.com/NixOS/nixpkgs/pull/237439/files#diff-d9e77bfcb681fae6baf681117c55d2b9119546a2a8727a876a8b497fa69dcd90).

However, after taking a closer look, contributing documentation is currently missing, unorganized, scattered and/or duplicated throughout various documents:
- A [Contributing section](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/README.md#contributing) in the top-level `README.md` containing some minimal info about branches
- The [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/CONTRIBUTING.md) file, which GitHub prominently links to when you open a pull request, containing some duplicated but also updated copies from the contributing section in the manual.
- The [Contributing section](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/doc/contributing.md) in the manual ([rendered](https://nixos.org/manual/nixpkgs/stable/#part-contributing)), containing a bunch of general docs, but also a lot of docs specific to `pkgs`. In fact that section sometimes assumes everybody just wants to make changes to `pkgs`
- Various sections in the Nixpkgs manual for contributing to specific parts, like [this one](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/doc/languages-frameworks/python.section.md#contributing-contributing) for Python (which has taken the `#contributing` anchor..), or [this one](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/doc/languages-frameworks/r.section.md#updating-the-package-set-updating-the-package-set) for R
- Various documents throughout the source code not included in the manual, like [this one](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/pkgs/development/haskell-modules/HACKING.md) for Haskell, or [here](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/pkgs/servers/nextcloud/packages/README.md) for nextcloud.

Instead of trying to shoehorn the documentation for RFC 140 into this mess, it would be better to first clean up the overall structure. Part of this was already discussed in https://github.com/NixOS/nixpkgs/issues/244056, and this PR will attempt to implement this roughly.

### Goal

The following organization is proposed:
- `README.md`: A non-technical contribution introduction, links to `CONTRIBUTING.md`
- `CONTRIBUTING.md`: General contribution guidelines that apply to all of Nixpkgs, such as:
  - The file structure of Nixpkgs, linking to more detailed `README.md`'s for individual parts 
  - Different ways of contributing: Proposing changes, Reviewing changes, Merging changes
  - Flow of changes from PR merge to release (including staging)
  - Coding Conventions (syntax, formatting, filenames)
- `**/README.md`: Contributing documentation specific to other parts of Nixpkgs, also linking to `CONTRIBUTING.md`. This should include how to modify, test and document each part of the code base.
  - `pkgs/README.md`: Contribution documentation for packages (creating, updating, testing packages, etc.)
  - `doc/README.md`: Contribution documentation for the user manual
  - `lib/README.md`: Contributing to `lib`, already done with https://github.com/NixOS/nixpkgs/pull/244044
  - ...
- Nixpkgs manual: No contributing docs anymore, only link to `CONTRIBUTING.md` and only include user-level documentation:
  - How to report bugs or request a change (using the issue tracker)
  - How to test pull requests (without reviewing the code)
  - How to check if merged pull requests are available in releases

This PR will attempt to set the baseline for this by at least moving the existing documentation to the right place and making it work together.

Best reviewed commit-by-commit!

### Todo

- [x] Define structure of `CONTRIBUTING.md`
- [x] Roughly move all docs relevant to all of Nixpkgs to `CONTRIBUTING.md`
- [x] Move all docs relevant to `pkgs` into a new `pkgs/README.md`
- [x] Clean up and reconcile moved documentation
  - I couldn't clean up _everything_, but I made a good effort for at least `CONTRIBUTING.md`
- [ ] Ensure everything is cross-linked nicely
- [x] Ensure that removed anchors in the manual keep working
- [x] Add myself as a code owner to all relevant files
  - See also https://github.com/NixOS/nixpkgs/pull/248166

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245243
base-commit: cb81c2b288b2c939151220d112d5eae48ad973d5
