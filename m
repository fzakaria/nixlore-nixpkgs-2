From: "stephaneyfx" <stephaneyfx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] numix-cursor-theme: patch inkscape command
Date: Thu, 29 Oct 2020 08:36:17 +0000
Message-ID: <102007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102007
X-GitHub-Login: stephaneyfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The generated cursor files were previously empty due to inkscape rejecting the command line argument. See #98481.

###### Things done
The theme is patched with a pending [PR to upstream](https://github.com/numixproject/numix-cursor-theme/pull/7) to use the long flags that are supported by both inkscape 0.x and 1.x.

Before this change, the generated cursor files have a size of zero. After this change, the cursors are valid and appear when selecting the theme.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102007
base-commit: 38bff9a5ed24607b7ea30cc6e455dfe67881f1e4
