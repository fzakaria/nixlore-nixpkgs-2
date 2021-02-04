From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] licenses: mark issl 'free' for inclusion in channels
Date: Thu, 04 Feb 2021 10:31:12 +0000
Message-ID: <111892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111892
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The ISSL license is currently only used for Intel MKL. Motivation
to permit this license in Hydra builds:

- Improves performance for many numerical and machine learning libraries.
- The license allows redistribution:
  https://software.intel.com/content/www/us/en/develop/articles/end-user-license-agreement.html#inpage-nav-3
- MKL is distributed by many other package repositories, such as
  Debian, Ubuntu, and Anaconda.

Also see discussion starting at: https://discourse.nixos.org/t/comparing-nix-and-conda/11366/8

cc @bhipple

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111892
base-commit: b46115380081d7e7fcc8cdaf97e228fbdcf17c1d
