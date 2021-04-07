From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Wed, 07 Apr 2021 17:01:03 +0000
Message-ID: <118743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Yet another LaTeXML packaging tweak. LaTeXML includes two `.sty` files ~and has a soft dependency on `dvisvgm` and `dvipng`, as well as a hard dependency on some texlive being available~.

This PR makes LaTeXML into a texlive ~binary~ package that can be combined with TeXLive. ~The `.sty` files themselves are available separately as `perlPackages.LaTeXML.tex`, if one wants to combine the styles only.`~

Edit: after perusing `texlive.combine`, I decided to keep it simple. Now `texlive.combine { perlPackages.LaTeXML; inherit (texlive) ...; }` simply adds the LaTeXML styles to texlive. This is done in the same way as `auctex`, `eukleides`, `noweb`.

Cc @veprbl

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118743
base-commit: 4335222fd5119562f37028ad18df05cc94329222
