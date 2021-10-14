From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-vault is broken
Date: Thu, 14 Oct 2021 20:33:15 +0000
Message-ID: <141668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141668
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't build plasma-vault because of the broken patch file

### Steps To Reproduce
Steps to reproduce the behavior:
```console
[user@system:~]$ nix-shell -p libsForQt5.plasma-vault
```

### Expected behavior
plasma-vault has been build successfully.

### Additional context
```console
[user@system:~]$ nix-shell -p libsForQt5.plasma-vault
these derivations will be built:
  /nix/store/4p5hzhlsd8znvw1lx17cr89yvbcyw5s7-plasma-vault-5.22.5.drv
building '/nix/store/4p5hzhlsd8znvw1lx17cr89yvbcyw5s7-plasma-vault-5.22.5.drv'...
qtPreHook
unpacking sources
unpacking source archive /nix/store/mdywfcj2xx0psc00wav4kcd8sr4pvy6n-plasma-vault-5.22.5.tar.xz
source root is plasma-vault-5.22.5
setting SOURCE_DATE_EPOCH to timestamp 1630410731 of file plasma-vault-5.22.5/po/zh_TW/plasmavault-kde.po
patching sources
applying patch /nix/store/ggj3m5jsji5k4gf2ly13i9b01cy6sxm1-encfs-path.patch
patching file kded/engine/backends/encfs/encfsbackend.cpp
applying patch /nix/store/zaa0z27j088f6xlxsh87a86fv5lfjrb0-cryfs-path.patch
patching file kded/engine/backends/cryfs/cryfsbackend.cpp
Hunk #1 FAILED at 241.
1 out of 1 hunk FAILED -- saving rejects to file kded/engine/backends/cryfs/cryfsbackend.cpp.rej
builder for '/nix/store/4p5hzhlsd8znvw1lx17cr89yvbcyw5s7-plasma-vault-5.22.5.drv' failed with exit code 1
error: build of '/nix/store/4p5hzhlsd8znvw1lx17cr89yvbcyw5s7-plasma-vault-5.22.5.drv' failed
```

### Notify maintainers
@ttuegel
@nyanloutre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.9, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre322478.e4ef597edfd, home-manager-21.05"`
 - channels(zatm8): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141668
