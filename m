From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] haskellPackages.termonad: Fix dependency on gi-vte
Date: Sat, 25 Jul 2020 06:17:55 +0000
Message-ID: <93798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93798
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Termonad broke in https://github.com/NixOS/nixpkgs/commit/4c8da32eaee9cb9f2e011cb22eaddfd013069409, because a new version of `gi-vte` was released upstream that requires bumped versions of all the `gi-*` libraries:

https://hackage.haskell.org/package/gi-vte-2.91.27

However, this PR depends on #93799, which needs to be merged into `master` first.

I also wanted to point out to @maralorn the `overrideScope` attribute. It allows you to do a "deep" override, so you don't have to recursively override stuff by hand.  I thought this might be able to be used to clean up the `neuron` overrides slightly.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/93798
base-commit: ed1623421fe0d53645973d50fced54e8c2548121
