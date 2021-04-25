From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] texlive: Refactors toward working texdoc
Date: Sun, 25 Apr 2021 05:11:25 +0000
Message-ID: <120578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120578
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main thing to notice is that `texlive` is now a package scope. Inside it, `texlivePackages` contains what was previously lexically-scoped local `tl`, and the previous interface is provided for compatibility. Evaluations are not slower from the minor testing I did, and may be slightly faster. Please review commit-by-commit.

`lib.makeScope'` now appears, with the interface of `lib.makeScopeWithSplicing` but the (non-deprecated) functionality of `lib.makeScope`, so that the `texlive` scope may be forwards-compatible with `lib.makeScopeWithSplicing`.

`buildenv` now passes through `preferLocalBuild` and `allowSubstitutes` so that `buildTexliveCombinedEnv` doesn't invoke `.overrideAttrs` to achieve that effect.

I'm not sure about names, so feedback is really appreciated there. I tried to keep `callPackage` in the child scope unambiguous.

###### Motivation for this change

While investigating solutions for #118757, working with TeX Live in Nixpkgs was a pain. It's now less of a pain, but still needs work in my opinion to have nice separation between TeX Live, CTAN, and the combination machinery. Something simple like overriding `texliveBin` works without gymnastics, and changes to helper functions can be experimented with without copying & pasting whole files, closer to the flexibility Nixpkgs provides for Python.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  (`No diff detected, stopping review...`)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/120578)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120578
base-commit: 4b7ccb341881d1773f250c2a2e3fa6d5cab6d848
