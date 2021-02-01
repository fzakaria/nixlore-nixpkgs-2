From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inconsolata: change source path for new google fonts
Date: Mon, 01 Feb 2021 12:01:16 +0000
Message-ID: <111556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111556
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#110027 updated google-fonts to a new version. In the source of the new
version, the built Inconsolata font files are in a different
subdirectory.

Package contents before #110027:
```
Permissions Size User Date Modified Name
.r--r--r--  108k root  1 Jan  1970  Inconsolata-Bold.ttf
.r--r--r--   95k root  1 Jan  1970  Inconsolata-Regular.ttf
```
Package contents after #110027:
```
Permissions Size User Date Modified Name
.r--r--r--  347k root  1 Jan  1970  Inconsolata[wdth,wght].ttf
```
Package contents after this:
https://termbin.com/vcwh

So this increases the font package size from a few hundred kilobytes to a few megabytes, but I think this is fine.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111556
base-commit: aba5be8be2d7bbf67a00b7e8ca0333739d3bc44d
