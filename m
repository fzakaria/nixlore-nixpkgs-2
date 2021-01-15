From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fontforge: 20200314 -> 20201107
Date: Fri, 15 Jan 2021 11:36:39 +0000
Message-ID: <109440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109440
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

###### Things done

Fontforge does have a huge amount of reverse dependencies, but the risk of breaking anything should be quite low, as it usually only generates font files.

I tested this by building `fontforge fontforge-gtk fontforge-fonttools` (against `master` though, current staging needs to rebuild lots of other stuff).

Also I checked, wether anything changes in the output of `dejavu_fonts`. Font files stay the same with the exception of `share/fonts/truetype/DejaVuMathTeXGyre.ttf`, which differs in large chunks. The new font looks good though, when viewed with `gnome-font-viewer`.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109440
base-commit: 1c9084ac53e8e454b7104a1774f91a2a7eb099cc
