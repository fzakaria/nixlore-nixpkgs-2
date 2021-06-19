From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] texlive.texdoc: build Data.tlpdb.lua
Date: Sat, 19 Jun 2021 19:40:09 +0000
Message-ID: <127492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127492
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes part of #118757 (making `texdoc` run).

Rough edges:
- to make `texdoc` fixed output, we need `Data.tlpdb.lua` to be reproducible, hence we need to backport a commit until the next texdoc release
- the urls for `tlpdb` duplicate the ones in `mkPkg`, ideally they should be generated from the same list (e.g. `mirrors`?)

To test: you must include some `tlType == "doc"` packages in `texlive.combine` (not all of them because we still have the conflicts of #118757). For instance
```bash
$ nix-shell -I nixpkgs=. --pure -p 'texlive.combine { inherit (texlive) scheme-infraonly texdoc luatex; pkgFilter = (pkg: with lib; with pkg; elem tlType [ "run" "bin" ] || elem pname [ "core" "texdoc" ]); }' --run 'texdoc -l texdoc'
 1 /nix/store/ryw8j0j05rh3sdr5fcglpsp91y3mdf33-texlive-combined-2021/share/texmf/doc/support/texdoc/texdoc.pdf
   = Package documentation
 2 /nix/store/ryw8j0j05rh3sdr5fcglpsp91y3mdf33-texlive-combined-2021/share/texmf/doc/support/texdoc/README.md
   = Readme
 3 /nix/store/ryw8j0j05rh3sdr5fcglpsp91y3mdf33-texlive-combined-2021/share/texmf/doc/support/texdoc/NEWS
 4 /nix/store/ryw8j0j05rh3sdr5fcglpsp91y3mdf33-texlive-combined-2021/share/texmf/doc/man/man1/texdoc.man1.pdf
Enter number of file to view, RET to view 1, anything else to skip:
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127492
base-commit: 65db0350fe3962c41b8604046ec9166976f80793
