From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] merge some of flake-utils into nixpkgs
Date: Sat, 15 May 2021 14:31:08 +0000
Message-ID: <123117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123117
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

90% of the flakes out there are using flake-utils' eachDefaultSystem.

Since all the flakes that use flake-utils also use nixpkgs as a dependency,
move that functionality here.

Before:
```nix
{
  description = "Flake utils demo";

  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system}; in
      rec {
        packages = {
          hello = pkgs.hello;
        };
        defaultPackage = packages.hello;
      }
    );
}
```
After:
```nix
{
  description = "Flake utils demo";

  outputs = { self, nixpkgs }:
    nixpkgs.lib.mapAttrsJump (nixpkgs.lib.systems.tier1 ++ lib.systems.tier2) (system:
      let pkgs = nixpkgs.legacyPackages.${system}; in
      rec {
        packages = {
          hello = pkgs.hello;
        };
        defaultPackage = packages.hello;
      }
    );
}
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
GitHub: https://github.com/NixOS/nixpkgs/pull/123117
base-commit: 80a3e0dc0ef11ecd7c6171318d2e3f2f5390b6ac
