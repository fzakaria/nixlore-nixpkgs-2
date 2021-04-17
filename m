From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] featherpad: 0.10.0 -> 0.18.0
Date: Sat, 17 Apr 2021 01:11:25 +0000
Message-ID: <119675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119675
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bumping from v0.10.0 released in May 2019, to v0.18.0 released in March 2021.  There are many improvements listed in the [changelog](https://github.com/tsujan/FeatherPad/blob/b1de5e41e01013157d8f0b026cfeb6049dee4c67/ChangeLog).  In terms of the derivation, there's a new dependency on Hunspell, and we switch from qmake to cmake as qmake doesn't find the hunspell library correctly.  (It tries to link against `-lhunspell`, whereas cmake finds the correct `-lhunspell-1.7`.)

Since there's a PR open to bump LXQT, it seems like a good time to bump FeatherPad too.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - +2,726,520 bytes.
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119675
base-commit: e5cc06a1e806070693add4f231060a62b962fc44
