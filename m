From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] phpPackages.composer2: 2.0.0 -> 2.0.12
Date: Thu, 22 Apr 2021 06:58:01 +0000
Message-ID: <120158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120158
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Backport of https://github.com/NixOS/nixpkgs/pull/120075#issuecomment-824337444

Wasn't able to cleanly cherry-pick from the original PR since `composer2` on 20.09 is in `pkgs/top-level/php-packages.nix` and `composer2 alias composer` is in  `pkgs/development/php-packages/composer/default.nix` on master.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/1rpd06al04ivgvqycwa2y4ifk0sb5blw-php-composer-2.0.0	  302251536
/nix/store/ifnfvsgkw5fwfg9xczam2qpx63fylb7k-php-composer-2.0.12	  302287088
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120158
base-commit: 50c40f0c6f4bbb762f9549fa69fb2c471f9b7b9c
