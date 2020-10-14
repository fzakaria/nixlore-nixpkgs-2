From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: Fix broken desktop files and mark packages as broken
Date: Wed, 14 Oct 2020 23:48:44 +0000
Message-ID: <100532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100532
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes all packages that are failed `nixpkgs-review` in #91790.
Packages that were broken prior to that PR were marked as broken.
Packages that failed because of #75729 were fixed.

Affected packages:

| Package | Broken reason | Fix | Maintainer ping |
|---------|---------------|-----|-----------------|
| frogatto | Build failure | Mark as broken | @astro |
| ~~ipmiview~~ | ~~Desktop file broken~~ | ~~Disable validation~~ Fixed in ~~#100534~~ #92053 | @vlaci |
| ostinato | Desktop file broken | Disable validation | @rick68 |
| ~~python37Packages.spyder~~ | ~~Build failure~~ | ~~Mark as broken~~ Fixed on master | @gebner |
| ~~react-native-debugger~~ | ~~Desktop file broken~~ | ~~Disable validation~~ Fixed on master | **No maintainers!** |
| sage | Python tests fail | Mark as broken | @timokau |
| sageWithDoc | Python tests fail | Mark as broken | @timokau |
| ~~softmaker-office~~ | ~~Hash mismatch in fixed output derivation~~ | ~~Mark as broken~~ Fixed on master | @danieldk |
| tdm | Desktop file broken | Disable validation | @cizra |
| termius | Download URL 403 | Mark as broken | @Br1ght0ne |
| toggldesktop | libtoggl build failure | Mark as broken | @yegortimoshenko |
| tome2 | Desktop file broken | Disable validation | @cizra |
| ~~ut2004demo~~ | ~~Download URL 404~~ | ~~Mark as broken~~ Fixed in #100424 | @abbradar |

###### Motivation for this change

Less build failures!

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review 100532"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100532
base-commit: 8da9d6967c27545659310fcdccbc5ef25bdef6b8
