From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Sat, 15 Aug 2020 21:39:49 +0000
Message-ID: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows easy building and distributing of all derivations needed to
enter a nix-shell with

    nix-build shell.nix -A inputDerivation

Or with cachix:

    nix-build shell.nix -A inputDerivation | cachix push $name

In more technical terms: This introduces the `.inputDerivation` attribute on all derivations created with `mkDerivation`. This is another derivation that can always build successfully and whose runtime dependencies are the build time dependencies of the original derivation.

### Motivation for this change
The recent blog post by @fzakaria (https://fzakaria.com/2020/08/11/caching-your-nix-shell.html) mentions:

> **tl;dr;** you can use the following invocation to cache your *nix-shell*
>
>     $ nix-store --query --references $(nix-instantiate shell.nix) | \
>        xargs nix-store --realise | \
>        xargs nix-store --query --requisites | \
>        cachix push your_cache

However after testing this I noticed that this caches more than needed due to multiple outputs not being handled separately. Since I had such an `inputDerivation` in the repo, I was able to compare it directly: Above command resulted in 653 paths, whereas `inputDerivation` only needed 475.

So I'm now upstreaming this such that it can be used by everybody. During my couple years in the #nixos IRC channel this kind of functionality was requested more than once, and with this PR there's finally a good builtin solution for it.

Ping @grahamc who once shared an original version of this
Ping @Ericson2314 @matthewbauer as people who are often involved with `make-derivation.nix`

And ping @zupo from [Niteo](https://niteo.co/), who sponsored this PR :)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/95536
base-commit: 87e093c06873cef2462893e4ee9fb96f563aadeb
