From: "varris1" <varris1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages: CONFIG_UNICODE required to support case folding
Date: Fri, 15 Jan 2021 08:12:24 +0000
Message-ID: <109432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109432
X-GitHub-Login: varris1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
NixOS is unable to mount partitions with case folding enabled due to not having CONFIG_UNICODE enabled. I have enabled it locally but if I have to use the NixOS installer it will get difficult.

**To Reproduce**
Steps to reproduce the behavior:
1. Format a partition with `mkfs.ext4 -O casefold`
2. Try to mount the partition
3. An error message will appear and the partition will not get mounted

**Expected behavior**
Successful mounting of the partition

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.5, NixOS, 21.03pre262347.257cbbcd3ab (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre262347.257cbbcd3ab, home-manager, nixpkgs-21.03pre263062.980c4c3c2f6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109432
