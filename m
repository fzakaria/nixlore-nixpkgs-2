From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] odpic: 3.3.0 -> 4.0.2
Date: Fri, 02 Oct 2020 12:50:51 +0000
Message-ID: <99385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99385
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

python3Packages.cx-oracle is broken with current odpic version.
Supersedes #91631

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nixpkgs-review:
```
3 packages failed to build:
python27Packages.cx_oracle python37Packages.patator python38Packages.patator

3 packages built:
odpic python37Packages.cx_oracle python38Packages.cx_oracle
```
patator is broken in master and release-20.09.
python27Packages.cx_oracle: cx_oracle 8 supports python 3.5+ only.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99385
base-commit: 3429b8de2b94673a91ba0f6c475590cc1e791135
