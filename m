From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: Init at 1.0.2902
Date: Thu, 15 Oct 2020 12:01:44 +0000
Message-ID: <100583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100583
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This vscode extension is based in some binaries that needs to be patched (elf) (won't work on nixos othewise).

https://github.com/NixOS/nixpkgs/issues/41189

Seems to be needed by quite a lot of people.

Might require some heavy level of maintenance over time.

However, as a lot of people depends on this (and this is already base on the work of others), I assume I won't be the sole maintainer of the package.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested in isolation via the following expression:
```bash
$ cd /path/to/my/nixpkgs
$ nix-build -I nixpkgs=. -E 'with import <nixpkgs> {config={allowUnfree = true;};}; vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [ms-vsliveshare.vsliveshare];}'
```
Used 2 such local instances of vscode with liveshare and validated that interaction is possible. Tested various commands (from this particular extension) from the command palette successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100583
base-commit: b073b546ac2b8c3ab0f3135627347febdcbd4c2c
