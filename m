From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] crate2nix: init at 0.8.0
Date: Tue, 17 Nov 2020 22:55:25 +0000
Message-ID: <104106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104106
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crate2nix is a tool that "generates nix build files for rust crates
using cargo".

(cherry picked from commit 011ecb8f904daf95f238cc594f016f15a97cd7f3)

###### Motivation for this change

pijul uses nixos-20.09 in its flake, and we would like to use crate2nix from Nixpkgs -- thus, please merge the crate2nix init into the 20.09 branch ❤️

(There have  been "init" backports in the past, so I'm hoping there is enough precedent for this to be non-controversial.)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

EDIT: Backport of https://github.com/NixOS/nixpkgs/pull/104027.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104106
base-commit: 8f5d93acaf28303430dff86e2c0d14990a2a1806
