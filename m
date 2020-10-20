From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] odpic: 3.3.0 -> 4.0.2
Date: Tue, 20 Oct 2020 10:37:21 +0000
Message-ID: <101133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101133
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.cx-oracle is broken with current odpic version

(cherry picked from commit 5abf2b4f6860be9411bb6a39fee66e19da149262)

Backport of: #99385

###### Motivation for this change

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

nixpkgs-review (same as in master):
```
3 packages failed to build:
python27Packages.cx_oracle python37Packages.patator python38Packages.patator

3 packages built:
odpic python37Packages.cx_oracle python38Packages.cx_oracle
```
patator is broken in master and release-20.09 due to missing dependency.
python27Packages.cx_oracle: cx_oracle 8 supports python 3.5+ only.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101133
base-commit: 05334ad78526ead39af85f846515606d9f052a11
