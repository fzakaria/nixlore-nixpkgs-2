From: "heavyrain266" <heavyrain266@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] river: refactor
Date: Sat, 01 May 2021 10:36:10 +0000
Message-ID: <121383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121383
X-GitHub-Login: heavyrain266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes for previous probably untested commit.
**Note**: Added xwayland into nativeBuldInputs since it's runtime dependency and packages in header are sorted by phases (easier dependency management)

Why?
- Run hooks in prebuild gives me segfault locally (tested on NixOS and kiss linux with nix)
- No needed super long description about design goals copied straight from project's readmie
- Derivation was built twice because of `zig build` in preBuild phase
- Looks like previous commiter doesn't know anything about zig and it's build system

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121383
base-commit: 468c34be50a91340e34598730b1076b44b9f667e
