From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] r-modules: update cran and bioc package lists
Date: Mon, 10 May 2021 01:59:56 +0000
Message-ID: <122409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122409
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build test-evaluation.nix --dry-run` passes.

Arrow is now v4.0.0, which matches with Arrow-cpp
version in master, see #81761.

Removes "DSpat" "cit" "ProbForecastGOP" "DSpat"
"dgmb" "rtiff" "rpg" from default.nix, these packages
have been removed from CRAN.

###### Motivation for this change
R package set is out of date.
Issue #81761 manually updated a single package, but recommended updating all packages when possible.
Used modified code from PR #122408, but the result should be independent of that PR.
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122409
base-commit: 64f945278d6fa553e79e28cafe9b086b6b0c16b6
