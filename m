From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sgdisk crashes with segmentation fault, can't create partition in GNOME Disks
Date: Mon, 06 Mar 2023 01:13:53 +0000
Message-ID: <219775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219775
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When creating a partition of any type in GNOME Disks, it throws the following error:

```
Error creating partition on /dev/sdc: Failed to determine /nix/store/dvx2w3x83i8qrrdhr4xxhnv7zvjvl9jc-gptfdisk-1.0.9/bin/sgdisk's version from: Process killed with a signal (udisks-error-quark, 0)
```

I'm assuming this isn't an issue upstream.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to a disk such as a USB stick in GNOME Disks that has free space
2. Create a new partition

### Expected behavior
GNOME Disks successfully creates the partition.

### Notify maintainers

@NixOS/gnome @ehmry

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[elnu@elnu:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/x6yjkzgmdppwi95y4gvm4lxi6q27936s-nix-info
copying path '/nix/store/x6yjkzgmdppwi95y4gvm4lxi6q27936s-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230226.7f5639f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219775
