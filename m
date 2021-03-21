From: "lenzj" <lenzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] epkowa: update iscan-data 1.39.1-2 -> 1.39.2-1
Date: Sun, 21 Mar 2021 21:46:35 +0000
Message-ID: <117147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117147
X-GitHub-Login: lenzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update iscan-data in epkowa package from 1.39.1-2 to 1.39.2-1

The upstream Epson server at https://support.epson.net/linux/src/scanner/iscan/ has removed the old tarball and replaced it with a new version as of 2020-07-22.

old file: iscan-data_1.39.1-2.tar.gz
new file: iscan-data_1.39.2-1.tar.gz

Fortunately the backup url at https://web.archive.org has been serving the old file in the meantime.  This pull request will update the package to use the new tarball and pull from the Epson server (the primary url).

###### Things done

Testing was conducted on a 20.09 system using an Epson V600 scanner and the following in /etc/nixos/configuration.nix:
```
nix.useSandbox = true;
nixpkgs.overlays = [
    (self: super: {
        epkowa = super.callPackage /path/to/my/nixpkgs/pkgs/misc/drivers/epkowa/default.nix {};
    })
];
```
I've also double checked that the new backup url serves the correct file at the link below:
https://web.archive.org/web/https://support.epson.net/linux/src/scanner/iscan/iscan-data_1.39.2-1.tar.gz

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
GitHub: https://github.com/NixOS/nixpkgs/pull/117147
base-commit: 7a6d0468bfe2210113636be6f9ce62ed9b9656c5
