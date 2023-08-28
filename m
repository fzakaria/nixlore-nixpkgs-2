From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS boots to tty1 instead of graphical session
Date: Mon, 28 Aug 2023 14:01:59 +0000
Message-ID: <251974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251974
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I suspect this has been the case since SDDM was [updated to 0.20.0](https://github.com/NixOS/nixpkgs/pull/239389) (I've suffered and lived with it for a while). The OS loads into tty1 for some reason, and I have to manually go to tty2 for the display manager to start. I haven't messed with any defaults myself and my config did not change when this began happening, so something broke in an update.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Use Plasma as DE (X11) on NixOS.
2. Turn on the computer.

### Expected behavior

Be greeted by SDDM/Plasma desktop after boot.

### Additional context

No apparent errors when checking with `journalctl -b`. SDDM starts automatically when I switch to tty2. Autologin is enabled (but I don't believe that matters).

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.8, NixOS, 23.11 (Tapir), 23.11.20230808.844ffa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251974
