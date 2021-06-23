From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/prometheus: Fix match groups
Date: Wed, 23 Jun 2021 11:26:47 +0000
Message-ID: <127889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127889
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Attempt to fix #126083 without reverting the entire environment substitution mechanism.

This needs a backport to 21.05 to unbreak Prometheus configs using match groups, so please consider if my "transition scheme" wrt. assertions and options are acceptable for that purpose.

###### Things done
- Test for match groups (which currently fails on unstable and 21.05) and substitution
- Switch to GNU gettext envsubst -- I believe I've mostly preserved the semantics of the current option, but hopefully someone who _uses_ it can test that. @pkern could you help? :slightly_smiling_face:
- Added a new option `environmentVariables` which explicitly needs to mention every variable that needs to be substituted. This is then fed to envsubst.
- Added an assertion that _hopefully_ protects anyone already using `environmentFile` from breaking their config in the opposite manner, by forgetting to mention the environment variables.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127889
base-commit: ef0352a03b1ec9afd79e4ffbe1df7ce9783d5547
