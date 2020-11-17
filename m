From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: Add nativeComp packaging infrastructure
Date: Tue, 17 Nov 2020 00:27:56 +0000
Message-ID: <104010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104010
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Ref: https://github.com/nix-community/emacs-overlay/issues/74

This is the start of some infrastructure to package native-compilation outputs for Emacs with `nativeComp` enabled.

I've tried to mimic the existing `site-lisp` pattern as much as possible:
- Packages build to `$out/share/emacs/native-lisp`.
- Populate `comp-eln-load-path` from `$profileDir/share/emacs/native-lisp` in `site-start.el`.
- Add an `EMACSNATIVELOADPATH` env variable to mimic `EMACSLOADPATH`. As upstream does not support a variable like this, add some code to `site-start.el` to populate `comp-eln-load-path` from it.
- Add support to `emacsWithPackages` to link `native-lisp` along with `site-lisp` for included elisp packages.

This is a draft because:
- [x] The packaged ELN files are not loaded by `comp` because they are hashed by both their content *and* their absolute file path. There is some code in `comp.c` that ignores the path part of the hash if it's located in `lispdirrel`, so perhaps there's a way to rename these files correctly to match what `comp` expects for a "system" load path.
  - _Update_: Commit https://github.com/emacs-mirror/emacs/commit/3ae309bd59c608b4262209e225b963a8f73450e6 fixes this by following symlinks before computing the hash, so `.eln` files are loaded from the Nix store now when using `emacsWithPackages`.
- [x] Upstream should probably support `EMACSNATIVELOADPATH` so we don't have to have the workaround in `site-start.el`. I've filed [#44726](https://debbugs.gnu.org/cgi/bugreport.cgi?bug=44726) to request this.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/104010
base-commit: 84bc4d25fed2ddb561812bdba912011f7825360e
