From: "bfcns" <bfcns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: config.networking.networkmanager.dns conflict
Date: Sat, 04 Mar 2023 00:22:16 +0000
Message-ID: <219438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219438
X-GitHub-Login: bfcns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
networking.networkmanager.dns cannot be changed to "none"
```
error: The option `networking.networkmanager.dns' has conflicting definition values:
       - In `/nix/store/<hash>-source/<mysystemname>/system/initsystem/networking.nix': "none"
       - In `/nix/store/<hash>-source/nixos/modules/system/boot/resolved.nix': "systemd-resolved"
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. set networking.networkmanager.dns = "none";

### Expected behavior
There would be no dns processing.

### Notify maintainers
@teams.freedesktop.members
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.14, NixOS, 22.11 (Raccoon), 22.11.20230302.96e1871`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219438
