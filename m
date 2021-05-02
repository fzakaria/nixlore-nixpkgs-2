From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] texlive: 2020 -> 2021
Date: Sun, 02 May 2021 20:31:15 +0000
Message-ID: <121535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121535
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to the latest texlive snapshot. Provide minor fixes for some items in `texlive.bin`.
I have built all packages in `texlive` and tested the updated binaries on some of my personal LaTeX projects.

###### Additional changes

Also changed `texlive.bin.dvisvgm` to again use the version provided by TeXLive instead of relying on upstream.

This PR also changes the `texlive.bin.core` package to use the `xpdf` provided by TeXLive. This might be controversial, but to me it seems like the best option as the version provided by Nixpkgs is marked as insecure. Of course, the version provided by TeXLive is equally insecure but should probably be fine to use within the context of TeX.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121535
base-commit: 4518794ee53d109d551c210a6d195b79e9995a90
