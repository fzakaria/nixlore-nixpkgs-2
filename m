From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Thu, 10 Jun 2021 08:35:22 +0000
Message-ID: <126458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The pre-combined schemes (`texlive.combined.scheme-*`) can be installed directly from the cache.

However, if you use `texlive.combine` to create a different output, the texlive packages will get rebuilt unless already present in the store.

**To Reproduce**
1. Remove all texlive packages from your store.
2. Run `nix-shell -p 'texlive.combine { inherit (texlive) scheme-minimal; }'`: texlive packages will be built.
3. Run `nix-shell -p texlive.combined.scheme-minimal`: texlive packages will be fetched.

Clearly 2 and 3 should behave in the same way. My guess is that they diverged after #107204.

Since the packages are in the cache after all, we should drop `allowedSubstitutes = false`. Unless there is a good reason for it, in which case maybe #107204 should be reverted?

Cc @xeji @veprbl

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126458
base-commit: 2c2b33c326a3faf5dc86e373dfafe0dcf3eb5136
