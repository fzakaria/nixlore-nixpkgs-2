From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix grab-site and python3Packages.lmdb
Date: Mon, 26 Apr 2021 20:38:57 +0000
Message-ID: <120785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120785
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes:
- python3Packages.lmdb
  - upgraded lmdb to fix a failing test with lmdb 0.9.28: https://github.com/jnwatson/py-lmdb/issues/278
  - removed the strange dependency on ludios_wpull, which was breaking the python38Packages.lmdb build
- grab-site, which depends on python37Packages.lmdb

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc maintainers @copumpkin @jb55 @vcunat

I confirmed that grab-site now builds and runs on NixOS master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120785
base-commit: 8e4fe32876ca15e3d5eb3ecd3ca0b224417f5f17
