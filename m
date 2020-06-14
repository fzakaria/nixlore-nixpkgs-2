From: "Aver1y" <Aver1y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] haskell: Make haskellPackages.callPackage overridable
Date: Sun, 14 Jun 2020 00:46:08 +0000
Message-ID: <90271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90271
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

Currently [nh2/static-haskell-nix](https://github.com/nh2/static-haskell-nix) overrides every executable package to add the required options for static compilation. This works, but it would be much nicer to just override `callPackage` to add these options, so that users can just use `callPackage`, `callCabal2nix` and `developPackage` from the resulting package set and have them work as expected (i.e. generate statically linked executables).

Previously `self.callPackage` was used in some places and `callPackage` in others. This patch makes it so that `self.callPackage` is used consistently, so we can override `callPackage` and have the overriden version be used everywhere.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90271
base-commit: 631bba9bb043bd0b6e56c94b04a728c7845c7588
