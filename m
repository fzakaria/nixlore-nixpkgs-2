From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Mon, 14 Sep 2020 20:16:05 +0000
Message-ID: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
pythonPackages.bcrypt was disabled for python older than 3.6: https://github.com/NixOS/nixpkgs/commit/87371b8f6338af8398410443868c1f7750840c4b

We still have some applications that cannot be upgraded from python 2 that require python-bcrypt
mysql-workbench, syncthing-gtk: https://github.com/NixOS/nixpkgs/issues/97642

ZHF: #97479

###### Things done
Added back pythonPackages.bcrypt 3.1.7 only for python older than 3.6

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97996
base-commit: d7357d08d500b65c32b61160174cafde95828d30
