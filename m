From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Ghc 9.2
Date: Sun, 30 May 2021 22:40:13 +0000
Message-ID: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Nixpkgs only contains GHC 9.0 (the latest stable) or `ghcHead` which is based on the future ghc 9.4 release. Therefore, they cannot test with the next release, GHC 9.2.

This commit introduces ghc 9.2 to nixpkgs.

Sorry, I've also took the opportunity to introduce two additional fixs:

- fix for the `ghc.X.Y.Z-binary` packageset creation, attribute `haskellCompilerName`, used by `callCabal2nix` was missing.
- fix for packages which do have a difference between `ghc.name` and `ghc.version`. For example, when `ghc.name` is `ghc-9.2.1` when `ghc.version` in instead `9.2.0.2021....`. It was leading to incorrect construction during `ghcWithPackages`.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124999
base-commit: 86e50ebca434ea3a00f152ac8ff63ee3fd92a523
