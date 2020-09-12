From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libndtypes, libxnd, libgumath: unstable-2018-11-27 -> unstable-2019-08-01, to fix gumath python package & darwin
Date: Sat, 12 Sep 2020 12:43:00 +0000
Message-ID: <97837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97837
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ZHF: #97479

This was really all just to fix `pythonPackages.gumath`. It seems it really just needed updating to cope with a newer `numpy` api. But `ndtypes`, `xnd`, and `gumath` all seem to come as an interrelated group of packages (and none of them seem to believe in actual named releases), so I bumped all of them to the last commit in each's `master` branch (this was around `2019-08-01` for all of them), hoping this would mean they're all intended to work together. Luckily none of them have any reverse dependencies outside their little clique, so this should be appropriate for inclusion in `release-20.09`.

Required some extended darwin tinkering to get the python packages to work there.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97837
base-commit: edeccedd869bf80771c3740ab1958db435fc3b5d
