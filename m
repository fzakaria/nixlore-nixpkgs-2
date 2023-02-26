From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux: Enable Multi-Gen LRU (MGLRU)
Date: Sun, 26 Feb 2023 10:47:00 +0000
Message-ID: <218417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218417
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

MGLRU was added in Linux 6.1. Should we enable it or at least build the kernel module and optionally enable it?

https://docs.kernel.org/admin-guide/mm/multigen_lru.html
https://www.phoronix.com/news/MGLRU-In-Linux-6.1
https://www.phoronix.com/news/MGLRU-LPC-2022
https://github.com/hakavlad/mg-lru-helper/blob/main/README.md

### Steps to reproduce

We don't have it available in linux kernel (only XanMod).

```
[root@gaming:~]# cat /sys/kernel/mm/lru_gen/enabled
cat: /sys/kernel/mm/lru_gen/enabled: No such file or directory
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 22.11 (Raccoon), 22.11.2630.e6d5772f351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218417
