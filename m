From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [haskell-updates] ghc.withPackages: Add wrapper for ghcide
Date: Thu, 04 Jun 2020 01:14:00 +0000
Message-ID: <89450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89450
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This might be controversial. So I am open to different approaches.

###### This is the problem:

When installing packages via `ghc.withPackages`, `ghcide` will not work on projects relying on this. Because the cabal in that project will choose the version of a dependency provided by ghc.withPackages` which then `ghcide` which does package discovery on it‘s own can‘t find, because it can‘t find packages from the wrapped `ghc`.

###### What I did

When building `ghc.withPackages` with `ghcide` as a package. The `ghcide` binary will be wrapped with the same environment variables as `ghc`.

###### Alternatives
The alternative is to tell users to grep the variables from the ghc wrapper used. But users will probably not find that documentation early and in between they have a broken ghcide which is hard to debug.

###### Problems
The problem with this approach is, that this will only help, if the user installs `ghcide` via `ghc.withPackages`. It wont work if `ghcide` is installed separately as `haskellPackages.ghcide`.

Yet I think that is useful setup that would be nice to support.

Of course special casing for certain packages in withPackages should be limited. If there is another more modular approach to achieve this, I would be open to that.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89450
base-commit: 755abb741b8481dd8a0fb154a471bc30a3429429
