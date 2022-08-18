From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: install-grub.pl fails when / is tmpfs
Date: Thu, 18 Aug 2022 23:11:16 +0000
Message-ID: <187361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187361
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm attempting to migrate my root onto a tmpfs. When rebuilding the system, the system errors when switching configurations and the grub boot menu doesn't get properly updated. The exact error is:

```
Failed to get blkid info (returned 512) for / on none at /nix/store/...-install-grub.pl line 205.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup / as tmpfs
2. Install grub in efi mode (not sure if it happens as well in legacy mode)

### Expected behavior
Grub installs succesfully

EDIT: My mistake. I had grub attempting to install efi at /boot/efi and itself at /boot, when /boot was part of the tmpfs, and hence obviously couldnt logically install itself there.

Duplicate of #94210

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187361
