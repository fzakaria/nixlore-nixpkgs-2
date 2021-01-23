From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.{gradient_sdk,paperspace}: removed
Date: Sat, 23 Jan 2021 10:11:14 +0000
Message-ID: <110576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110576
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `python3Packages.gradient_sdk` package [is broken](https://hydra.nixos.org/build/134967105). The main motivation is to fix the build. However, this package is no longer maintained at PyPI (the project has been renamed and moved to a different repository).

This change also removes `python3Packages.paperspace` (which depends on `gradient_sdk`). This package has also been renamed in PyPI and moved to a different repository.

This pull request is an alternative to #110565

###### Things done

`nix-review wip` output:
```
6 packages removed:
python3.7-gradient_sdk (†0.0.4) python3.7-paperspace (†0.2.0) python3.8-gradient_sdk (†0.0.4) python3.8-paperspace (†0.2.0) python3.9-gradient_sdk (†0.0.4) python3.9-paperspace (†0.2.0)
```
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110576
base-commit: f6a583eeece936a1d917de67194fec4b6c74cf1f
