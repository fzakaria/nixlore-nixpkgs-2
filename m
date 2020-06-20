From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] efibootmgr,openldap: Cross compilation fixes
Date: Sat, 20 Jun 2020 10:31:10 +0000
Message-ID: <91156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91156
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```console
[nix-review@ava:~/nixpkgs]$ nix-build -A efibootmgr -A pkgsCross.aarch64-multiplatform.efibootmgr -A openldap -A pkgsCross.aarch64-multiplatform.openldap
/nix/store/8m8cisgdjpzbrn2mrljbcaf9yvafgdkc-efibootmgr-17
/nix/store/52g903z38xwpyg03qnyi0p2xhqh2n9f7-efibootmgr-17-aarch64-unknown-linux-gnu
/nix/store/r54mh08dlmv86cb6c8p20904ljiyrvw9-openldap-2.4.50
/nix/store/kgs9smc6j0vs7734fn7yl04wps3bmwv5-openldap-2.4.50-aarch64-unknown-linux-gnu
```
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91156
base-commit: 1ce06d244855a032598ba7a2daecc5b4600cb587
