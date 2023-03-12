From: "paulwalker-dev" <paulwalker-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomodeset required on Linux v5.15.99 with i915 graphics
Date: Sun, 12 Mar 2023 23:21:14 +0000
Message-ID: <220909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220909
X-GitHub-Login: paulwalker-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Systemd seems to hang during boot without "nomodeset" being set as a kernel parameter under intel graphics

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use intel integrated graphics.
2. Boot from Linux v5.15.99 with a graphical target set.

### Expected behavior
Modeset should work and allow Display Managers like GDM to appear.
This also applies to X11 and Wayland window/desktop managers.

### Notify maintainers
@Ma27

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.97, NixOS, 22.11 (Raccoon), 22.11.20230310.824f886`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220909
