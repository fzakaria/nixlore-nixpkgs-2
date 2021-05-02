From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] texlive: add new tlpdb parser [WIP]
Date: Sun, 02 May 2021 13:32:18 +0000
Message-ID: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
With apologies for dropping this completely out of the blue... The current `texlive.combine` approach has some pain points when you want to do your own combination, especially the fact that formats are recompiled constantly.

So I upgraded `tl2nix.sed` to a perl script that exposes all the details about hyphenation patterns, formats and font maps, and in principle metadata (disabled as it cannot be used with `combine.nix`). I have added *a lot* of error checking if something uncovered appears in `texlive.tlpdb`. The new `pkgs.nix` (now `texlive-snapshot.tlpdb.json`) is slightly larger, but not by a lot.

It is also a start towards supporting other repositories https://github.com/NixOS/nixpkgs/issues/99592#issuecomment-706809876.

This is just an idea, and certainly it is not as concise as `tl2nix.sed`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I checked that the packages come out with the same fixed hashes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121511
base-commit: 357e6b3560f008ac5b1974c9027ba78c4b277c6b
