From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Fri, 23 Oct 2020 08:05:28 +0000
Message-ID: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change updates SageMath to the latest version, migrates to Python 3, and gets rid of most of the current workarounds.

Depends on:
- <del>https://github.com/NixOS/nixpkgs/pull/101327</del>
- <del>https://github.com/NixOS/nixpkgs/pull/101382</del>
- <del>https://github.com/NixOS/nixpkgs/pull/101830</del>
- <del>https://github.com/NixOS/nixpkgs/pull/101876</del>

Part of https://github.com/NixOS/nixpkgs/issues/101964

TODO:
- Make `env-locations`, `sage-env` and `sage-with-env` suitable with the new upstream scripts.
  - `env-locations`: patch `src/bin/sage-env-config.in` and `build/pkgs/sage_conf/src/sage_conf.py` instead (?)
  - `sage-env`: use upstream `sage-env` instead (?)
  - `sage-with-env`: TBD
- Run tests and look at failures.
- Update documentation if needed.
- Check `.nix` files if more cleanup and/or simplification is possible.

This is work-in-progress, but any comments or suggestions are welcome!

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101447
base-commit: e7359d6120c724ab64f06138a27073b41570d655
