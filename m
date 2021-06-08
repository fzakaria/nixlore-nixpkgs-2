From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghc: 8.10.4 -> 8.10.6
Date: Tue, 08 Jun 2021 11:50:11 +0000
Message-ID: <126195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126195
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Release Notes](https://downloads.haskell.org/~ghc/8.10.5/docs/html/users_guide/8.10.5-notes.html)

Main interest for us apart from general bug fixes is the ability to target `aarch64-darwin` which nixpkgs/NixOS supports in a limited capacity as of 21.05.

However, GHC 8.10.5 has an [issue in RTS](https://gitlab.haskell.org/ghc/ghc/-/issues/19763) which breaks (presumably) haskell-language-server and doctest-based testsuites. Since we generally execute test suites, this causes severe regressions in `haskellPackages`. However, it looks like we can apply an [upstream patch](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/5915) to remedy the situation.

The following things would need to be done to make it viable to upgrade our GHC:

* [x] Apply the RTS patch export `allocateWrite` OR upgrade to 8.10.6 when it gets released
* [ ] Package binary GHC 8.10.5 (or 8.10.6) to be able to natively bootstrap `aarch64-darwin` GHC and enable that platform for `haskellPackages`.

In its current state the PR may allow cross compiling for `aarch64-darwin` (but I haven't tested this) which may be useful for interested parties. For nixpkgs itself this is not interesting since we don't rely on cross compilation to provide packages for that platform (except for the bootstrap).

I'm not sure how much I'll be work on GHC 8.10.5 in the near future — I have no stake in `aarch64-darwin` and no way of testing it, so it doesn't really make sense for me. If someone else wants to take point on this, I'll be happy to review PRs target towards `haskell-updates-ghc-8.10.5`.

When GHC 8.10.6 gets released, I'm interested in testing it on `haskell-updates` with the help of Hydra.

cc @TerrorJack @domenkozar @NixOS/haskell

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126195
base-commit: caa9f451d1efab9f542db49d065e5479ea573c36
