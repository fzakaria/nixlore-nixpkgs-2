From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Sun, 22 Jan 2023 11:32:58 +0000
Message-ID: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. add bcachefs to boot.supportedFilesystems

### Build log
```
building '/nix/store/25h43lfhj7rl4b03m070jkzf9m4189vy-linux-config-6.1.7-bcachefs-unstable-2022-12-29.drv'...
unpacking sources
unpacking source archive /nix/store/jwgfb0mwqdvqpvhy9p8l5csvp4p1kbz0-linux-6.1.7.tar.xz
source root is linux-6.1.7
setting SOURCE_DATE_EPOCH to timestamp 1674039514 of file linux-6.1.7/virt/lib/irqbypass.c
patching sources
applying patch /nix/store/hxqx22d2acr51drgh1gb4i3kfk256lkc-bcachefs-8f064a4cb5c7cce289b83d7a459e6d8620188b37.diff
<snip>
patching file kernel/trace/trace.c
Hunk #1 succeeded at 1680 (offset 1 line).
Hunk #2 succeeded at 3753 (offset 1 line).
Hunk #3 FAILED at 6788.
Hunk #4 succeeded at 6829 (offset 14 lines).
Hunk #5 succeeded at 6855 (offset 14 lines).
Hunk #6 succeeded at 6873 (offset 14 lines).
Hunk #7 succeeded at 9916 (offset 16 lines).
1 out of 7 hunks FAILED -- saving rejects to file kernel/trace/trace.c.rej
```
### Notify maintainers

@davidak @Madouura @Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 23.05 (Stoat), 23.05pre445203.5ed48194335`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212086
