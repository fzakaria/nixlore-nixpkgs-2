From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quodlibet D-Bus interface doesn't work
Date: Sun, 05 Feb 2023 11:49:55 +0000
Message-ID: <214736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214736
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to contact quodlibet over the d-bus interface, it simply fails.

### Steps To Reproduce

Steps to reproduce the behavior:
1. install dbus-send
1. start playing a song on quodlibet
1. dbus-send --session /net/sacredchao/QuodLibet --dest=net.sacredchao.QuodLibet --type=method_call --print-reply net.sacredchao.QuodLibet.PlayPause

Output:

> Error org.freedesktop.DBus.Error.Spawn.ExecFailed: Failed to execute program net.sacredchao.QuodLibet: No such file or directory

### Expected behavior

The song should pause

### Screenshots

This also happens on d-feet

![image](https://user-images.githubusercontent.com/2829538/216816436-2d5429ec-d3f5-4cfd-a42f-3e9d25e45727.png)

### Additional context

The d-bus interface is useful for controlling quodlibet either through scripts or through keybindings (e.g KDE)

|  KDE shortcut configuration using DBus |
| --- |
| ![KDE shortcut configuration using DBus](https://user-images.githubusercontent.com/2829538/216816499-debc2de5-9f8b-4f9e-a10f-3a264ee2ad26.png) |
****

### Notify maintainers

@coroa pbogdan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 22.11 (Raccoon), 22.11.2251.f7543a7539a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214736
