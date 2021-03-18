From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] coqPackages: etc
Date: Thu, 18 Mar 2021 00:30:24 +0000
Message-ID: <116690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many backward compatible changes
- additional format `owner/repo:branch` to fetch sources in meta-fetcher
- new argument `origin` to `coq` and `mkCoqDerivation` in order to
  replace the current input `version` attribute, so that ultimately
  the input and output `version` coincide. To preserve backward compatibility
  we still allow to use `version` instead of `origin` but we send a warning
  if the input and output versions differ. (This might be turned into an
  error in the future).
  + Refactored `coqPackages` to pass it to every derivation,
- `mkCoqDerivation` can now take a function instead of an attribute set,
  the argument is a previous iteration of the arguments that `mkCoqDerivation`
  pass to `mkDerivation`, mostly to get the computed version.
  + simplified derivation of `mathcomp-analysis` thanks to this.

All changes are duely documented

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116690
base-commit: b4fd0a9118f91a0b8523dc48c22b18c82409ae68
