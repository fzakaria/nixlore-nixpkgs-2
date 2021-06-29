From: "ivan-tkatchev" <ivan-tkatchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 29 Jun 2021 14:22:29 +0000
Message-ID: <128632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

The current state of `apache-airflow` in nixpkgs is outdated and broken.
```
{
  pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/tags/21.11-pre.tar.gz") {}
} :
with pkgs;
let
  pypkgs = (python37.withPackages (p: [ p.apache-airflow ]));
in
mkShell {
  buildInputs = [ pypkgs ];
}
```
results in this error:
```
ERROR: Could not find a version that satisfies the requirement croniter<0.4,>=0.3.17 (from apache-airflow)
ERROR: No matching distribution found for croniter<0.4,>=0.3.17
builder for '/nix/store/pbm52xzb1gjci3i06lw8pqkls7dxzpnb-python3.7-apache-airflow-1.10.5.drv' failed with exit code 1
cannot build derivation '/nix/store/q4h0ma9abx5h85r1wa1ccvs0y1ff6szg-python3-3.7.10-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q4h0ma9abx5h85r1wa1ccvs0y1ff6szg-python3-3.7.10-env.drv' failed
```
This merge request updates apache-airflow to the latest version and fixes build bugs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128632
base-commit: f29159e2e8f5484eb64d82b9dcb8e15f205f781c
