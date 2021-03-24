From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libpst: build as shared library, evolution: enable importing Outlook .pst data files
Date: Wed, 24 Mar 2021 00:08:24 +0000
Message-ID: <117424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117424
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to import outlook email .pst files into evolution mail.

###### Things done
Build libpst shared, add it to evolution buildInputs
```term
$ nix path-info -S evolution-old/
/nix/store/8p3ii0dwbsrx6dxrba1zzkh6mp1mi9gl-evolution-3.38.4	 1199130256
$ nix path-info -S evolution-new/
/nix/store/f11sln8v1zgc5z79f5mbj4wg3ksjxfp4-evolution-3.38.4	 1202443944
```
```term
$ nix path-info -S libpst-old/
/nix/store/1krnd7jmj84cyzcvb3wkncss1hiwn1j8-libpst-0.6.75	   67126848
$ nix path-info -S libpst-new/
/nix/store/ynvizdy0r3f3b1q1j33mmcfkk2l0vv51-libpst-0.6.75	   66852816
```
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117424
base-commit: 4d260497c64cfa8463fb21ffaec46b89f114e89c
