From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] kmail, kontact: wrap external executable dependencies
Date: Mon, 21 Jun 2021 23:59:49 +0000
Message-ID: <127728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

follow-up to #108824

It turns out that the wrapping done for each KDE PIM component needs to
be done for the component itself as well as for kontact, which then
aggregates all of these components as KParts.
This commit introuduces specifying these wrapping dependencies in a
separate file to make them available for import from their respective
derivations.
It is designed to be extendable in case other PIM components turn out to
require external executables as well.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

DISCLAIMER: Due to the impure runtime discovery of KParts in `kontact`, I only tested the execution and proper calling of external executables in `kontact` via a backport of these changes to release-21.05. As these branches do not diverge largely yet, that shouldn't be a problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127728
base-commit: 98991704cb5f9920c6d01c67c81cc1e8d20af05a
