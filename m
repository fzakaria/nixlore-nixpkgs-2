From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam tray icon not interactable
Date: Sun, 10 Jul 2022 22:21:25 +0000
Message-ID: <181018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181018
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Left or right clicking the steam tray icon doesn't do anything.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch steam in terminal
2. Right click and left click steam icon in system tray
3. Nothing happens in tray, error in terminal

```
(steam:1945685): LIBDBUSMENU-GLIB-WARNING **: 15:02:00.203: About to Show called on an item wihtout submenus.  We're ignoring it
```

### Expected behavior
Should show tray menu or open steam

### Additional context
Using KDE, full system flake here https://github.com/LunNova/nixos-configs/tree/305102a3f922edb0ae08ed0f8472ad52c7bb9f66/

Seems to match https://github.com/ValveSoftware/steam-for-linux/issues/4795 so may be fixable by adding   `libindicator` `libdbusmenu` and `libappindicator` to the steam FHS env if any are missing.

### Notify maintainers
@jagajaga @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.6, NixOS, 22.11 (Raccoon), 22.11.20220708.b39924f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(lun): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181018
