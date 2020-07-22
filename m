From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] k2pdfopt: 2.51a -> 2.53
Date: Wed, 22 Jul 2020 09:00:52 +0000
Message-ID: <93631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93631
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bump to latest version. See: https://www.willus.com/k2pdfopt/k2pdfopt_version.txt

k2pdfopt is a pain to package. Instead of shipping patches for mupdf,
leptonica, and tessertact, k2pdfopt includes modified source files for these
packages.  Individual files from the {mupdf,leptonica,tesseract}_mod/
directories are intended to replace the corresponding source files in the
upstream packages, for a particular version of that upstream package.

The previous packaging approach involved manually replacing these files and
producing patches which could then be applied to those packages.  The benefit
of creating and applying these patches in this way is that minor updates
(esp. security fixes) might still allow these patches to apply successfully.

The current approach creates these patches using nix. This has the benefit of
easier review and should hopefully be simpler to update in the future.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93631
base-commit: e06e699c84a18b121935cbd2410d3c3725236faf
