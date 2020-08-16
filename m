From: "sonowz" <sonowz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.ihaskell-*: unbreak
Date: Sun, 16 Aug 2020 16:25:34 +0000
Message-ID: <95606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95606
X-GitHub-Login: sonowz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Confirmed that `ihaskell` and `ihaskell` related packages build succeeds in current status

Packages that succeeds:
  - ihaskell
  - ihaskell-aeson
  - ihaskell-blaze
  - ihaskell-charts
  - ihaskell-diagrams
  - ihaskell-gnuplot
  - ihaskell-graphviz
  - ihaskell-hatex
  - ihaskell-hvega
  - ihaskell-inline-r
  - ihaskell-juicypixels
  - ihaskell-magic

Packages that fails:
  - ihaskell-basic
  - ihaskell-display
  - ihaskell-parsec
  - ihaskell-plot
  - ihaskell-rlangqq
  - ihaskell-widgets

Some looks like deprecated ('basic', 'display'), others are really broken codes due to GHC version changes
I tested within NixOS 20.03 using following command:
```bash
nix-build -A haskellPackages.ihaskell-****** --arg config '{allowBroken = true;}'
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/95606
base-commit: c8e5633c7af28b4850eb8cba0401a94350b9b2f7
