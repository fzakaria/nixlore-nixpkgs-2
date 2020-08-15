From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.phik: fix deps
Date: Sat, 15 Aug 2020 18:46:20 +0000
Message-ID: <95521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95521
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

noticed it was broken reviewing: #95516
```
  ERROR: Could not find a version that satisfies the requirement joblib>=0.14.1 (from phik==0.10.0) (from versions: none)
  ERROR: No matching distribution found for joblib>=0.14.1 (from phik==0.10.0)
  builder for '/nix/store/jl1bkb8m9dhq6kpz6bak2jlvmra34mi7-python3.8-phik-0.10.0.drv' failed with exit code 1
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
https://github.com/NixOS/nixpkgs/pull/95521
2 packages built:
python37Packages.phik python38Packages.phik
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95521
base-commit: b7be00ad5ed0cdbba73fa7fd7fadcb842831f137
