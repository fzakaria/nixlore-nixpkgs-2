From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Tue, 13 Apr 2021 19:52:19 +0000
Message-ID: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a tentative fix for #118745, with the least intrusive change I could think of. The behaviour should be as correct as it gets, since now the linking is done with two calls to `buildEnv`, instead of generating the `bin/` folder manually. ~The package man pages are still done by hand, unfortunately, but I have checked the tlpdb file, and it seems safe to do.~ Edit: the man pages are handled reliably now.

**Note.** The patches exposes a `texmf-dist` directory from the binary packages that was not there before, including yet another copy of `texmf.cnf` from `texlive-bin`. This should have no effect, as `TEXMFDIST` is already set to `texmf` anyway.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS (`scheme-full`)
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119362
base-commit: 677c32f5c6f1c02c1292995a9725d459d27f2785
