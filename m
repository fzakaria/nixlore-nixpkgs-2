From: "osmano807" <osmano807@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Long boot with devices with ":" in path
Date: Thu, 17 Aug 2023 22:23:40 +0000
Message-ID: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836
X-GitHub-Login: osmano807
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
NixOS on boot loops waiting for devices with wrong names.

According to https://github.com/NixOS/nixpkgs/blob/30733fceb445ed9ac1aa2528ceb2ea6238d88d4a/nixos/modules/system/boot/stage-1-init.sh#L91C4-L91C4 device paths are split by ":", but for some persistent block device names we have ":" in valid paths.

```
❯ ls /dev/disk/by-path
pci-0000:00:07.1-ata-2    pci-0000:00:10.0-scsi-0:0:0:0        pci-0000:00:10.0-scsi-0:0:0:0-part2
pci-0000:00:07.1-ata-2.0  pci-0000:00:10.0-scsi-0:0:0:0-part1  pci-0000:00:10.0-scsi-0:0:0:0-part3
```

The boot is stuck trying to load:
```
waiting for device /dev/disk/by-path/pci-0000 to appear....
waiting for device 00 to appear....
waiting for device 10.0-scsi-0 to appear....
waiting for device 0 to appear....
waiting for device 0 to appear....
waiting for device 0-part3 to appear....
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS using /dev/disk/by-path devices
2. Get boot waiting loop

### Expected behavior
Boot without waiting for nonexistant devices

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/321379/eb457655-8154-48ec-a556-4043a346e3a0)

### Notify maintainers
@Madouura 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
╰─❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.05 (Stoat), 23.05.20230817.8fe0514`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/rwg22rlfgk967c9grlpba44m3ydrk8iy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249836
