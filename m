From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Haskell generic args builder modifier backport
Date: Tue, 02 Feb 2021 15:24:12 +0000
Message-ID: <111660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111660
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#109059 introduced "generic builder arguments modifier" functionality to the nixpkgs Haskell builder, which allows users to make modifications to the whole package set being used within `shellFor` when compiling dependencies and then again when compiling the "dummy" package that's used to create the final shell.

The intended use-case is to support users who want to disable test suites, benchmarks, haddocks, etc. for the Haskell dependencies, but re-enable them for the packages within the final shell.

This can be useful when developing a complex local package with lots of overrides; building the package set can be prohibitively complex when having to override lots of test dependency breakage, but one would still want to run the test/benchmark suite of the _local_ package (and thus have Nix pull down all of _its_ dependencies into the shell).

###### Things done

Cherry picked 335f1fb25f2f784e496dc4e5560cea7e3414a7a8 and 95d0e6c1b8adca3a03c5e79fc1dba84b5c1f68d6 from the main branch onto the `release-20.09` branch. It _seems_ like there were some other changes that got mixed in from previous commits, so let me know if I should go back and rework this PR (e.g. maybe try to find those older commits and cherry-pick them first).

cc @cdepillabout @expipiplus1 since you helped me out with the initial work and seem to have the most working familiarity with this stuff of the active contributors.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/111660
base-commit: 9b838c8f9d2d60b023b8e2c48588ce6639845e52
