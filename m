From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages-libre fails on nixos-20.03
Date: Fri, 25 Sep 2020 15:20:02 +0000
Message-ID: <98764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98764
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**
Setting `boot.kernelPackages = pkgs.linuxPackages-libre` in configuration.nix makes `nixos-rebuild` fail on nixos 20.03.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `boot.kernelPackages = pkgs.linuxPackages-libre` in configuration.nix
2. Run `nixos-rebuild build`

**Expected behavior**
Package builds without errors.

**Additional context**
Build errors:
```
../drivers/bluetooth/btmrvl_sdio.c:331:20: warning: missing terminating " character
  331 |  .firmware       = "mrvl/sdsd8977_combo_v2/*(DEBLOBBED)*/,
      |                    ^
../drivers/bluetooth/btmrvl_sdio.c:331:20: error: missing terminating " character
  331 |  .firmware       = "mrvl/sdsd8977_combo_v2/*(DEBLOBBED)*/,
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../drivers/bluetooth/btmrvl_sdio.c:332:2: error: expected expression before '.' token
  332 |  .reg            = &btmrvl_reg_8977,
      |  ^
../drivers/bluetooth/btmrvl_sdio.c:349:20: warning: missing terminating " character
  349 |  .firmware       = "mrvl/sdsd8997_combo_v4/*(DEBLOBBED)*/,
      |                    ^
../drivers/bluetooth/btmrvl_sdio.c:349:20: error: missing terminating " character
  349 |  .firmware       = "mrvl/sdsd8997_combo_v4/*(DEBLOBBED)*/,
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../drivers/bluetooth/btmrvl_sdio.c:350:2: error: expected expression before '.' token
  350 |  .reg            = &btmrvl_reg_8997,
      |  ^
```

Link to Hydra build: https://hydra.nixos.org/build/127861800/nixlog/1

**Notify maintainers**
@alyssais 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67-gnu, NixOS, 20.03.3021.5659cb448e9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(kpg): `"nixos-20.09-20.09alpha417.a780c60f9f7, nixpkgs-21.03pre243895.72b9660dc18"`
 - channels(root): `"nixos-20.03.3021.5659cb448e9"`
 - nixpkgs: `/home/kpg/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: linuxPackages-libre
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98764
