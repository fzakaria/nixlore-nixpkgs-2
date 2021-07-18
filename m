From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] bisq-desktop: Nix package improvements
Date: Sun, 18 Jul 2021 03:12:22 +0000
Message-ID: <130511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130511
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

 1. Add the Bisq version number to the desktop menu entry.
 2. Fix the *.desktop categories.
 3. Use the embedded Tor binary instead of executing Tor with a script.
 4. Update Bisq from 1.7.0 to 1.7.2
 5. Add Java VM optimizations that can reduce memory consumption starting with Bisq 1.7.2
 6.  Add updater script with signature verification.

###### Minimum version requirement

 Sometimes the Bisq network raises the minimum required Bisq version. Adding the version number so that it's displayed in the desktop environment's menu makes it easy for users to confirm whether they have the necessary version.

###### Free Desktop categories

 Originally, there were two main categories assigned, which violates the Free Desktop standard. This change removes one of the main categories and adds an auxillary category.

###### Return of The Embedded Tor Binary

Bisq comes with an embedded Tor binary (provided by a third party), but we don't use it in this package because it's build for a FHS-abiding Linux distro; Meaning, Tor won't execute because it tried to load libraries from standard locations. To address this problem, the Nix package launches an ephemeral Tor instance for Bisq. The approach works, but it does mean having to manage the tor process, something which is already handled well by Bisq.

This change modifies the Bisq Jar archive such that it launches the Tor binary from Nixpkgs, allowing Bisq to manage Tor as it does on other Linux distros and operating systems. In a nutshell, when Bisq is launched it extracts a copy of the tor binary from its Jar file and saves it in the Bisq data directory. It is then executed from there. Since Nix doesn't know that Bisq has a runtime dependency on Tor, this change modifies the launcher script to contain a reference to Tor, thus convincing Nix that Tor is a runtime dependency.

###### Updater script

The newly-added updater script allows existing Nix infrastructure to check for Bisq updates and create a corresponding Nixpkgs pulll request. The updater includes signature verification, so that's one less step which needs to be done manually.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - ~[ ] macOS~
   - [x] other Linux distributions
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests]~(https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ~[ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`~
- [X] Tested execution of all binary files (usually in `./result/bin/`). Successfully completed a trade.
- ~[21.11 Release Notes (or backporting 21.05 Relase notes)]~(https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - ~[ ] (Package updates) Added a release notes entry if the change is major or breaking~
  - ~[ ] (Module updates) Added a release notes entry if the change is significant~
  - ~[ ] (Module addition) Added a release notes entry if adding a new NixOS module~
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130511
base-commit: 7a70d3c4d54277cb20f07694328a88f786ec0cba
