From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma: Wayland applications don't follow GTK theme
Date: Fri, 08 Jul 2022 14:14:26 +0000
Message-ID: <180720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180720
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KDE Plasma allows setting GTK themes in System Settings > Application Style > Configure GNOME/GTK Application Style.
While the configuration works on X11/XWayland, on pure Wayland the GTK applications won't be themed at all (at most they'll only follow the dark theme). Even the window decoration will only be the close button (without having the maximize and minimize buttons like you'd expect).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.xserver.desktopManager.plasma5.enable = true;`;
2. Start Plasma Wayland (on TTY it can be done with `dbus-run-session startplasma-wayland`);
3. Make sure to set the GTK theme in the settings;
4. Open a GTK app that runs on pure Wayland (you can check with `xeyes`: the eyes won't follow the cursor if a Wayland app is focused);
5. The app won't be themed.

### Expected behavior
The app should be themed.

### Screenshots
The app on the left is clearly not themed.
![image](https://user-images.githubusercontent.com/40663462/178008862-0eea9ade-dd8b-4030-85af-e87ef24911fd.png)

### Additional context
Can reproduce with a basic `configuration.nix` and a new user. 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.9-zen1, NixOS, 22.11 (Raccoon), 22.11pre390234.2770cc0b1e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180720
