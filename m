From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] elm-format: 0.8.4 -> 0.8.5
Date: Tue, 09 Feb 2021 03:57:14 +0000
Message-ID: <112457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112457
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release of elm-format.

Notes:
- elm-format is now split into a few internal packages, which are now added via cabal2nix
- bimap-0.3.3 is added temporarily.  I think 0.4.0 should be safe to switch to (though haven't tried it yet), but I'd have to cut a new release tag to relax the version bounds.
- elm-format now uses ghc-8.10.4; I switched pkgs/development/compilers/elm/default.nix to use 8.10.3 instead of 8.8.3.  I tried building elm, elmi-to-json, and elm-instrument and they all seemed to work fine, but I think elm-format would also probably compile okay with 8.8.3 (though I didn't check for sure).   I think ideally things should be set up to allow the different tools to have different ghc versions, esp as I'm planning to move elm-format to ghc-9 in the next release, but I'm not sure I know enough about nixpkgs to attempt a change like that.

cc @turboMaCk  @domenkozar

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112457
base-commit: 50d34017c234ac075298658c77817499aa713d58
