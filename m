From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma5 + xdg-user-dir: plasma5 xorg session does not autostart xdg-user-dirs.desktop
Date: Fri, 24 Mar 2023 17:50:29 +0000
Message-ID: <222925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222925
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is what I observe for NEW user with clean home directory.
configuration.nix has only plasma5 enabled.

```
> find ~ -name *dirs.dirs
> ls -1 ~
Desktop
> xdg-
xdg-desktop-icon      xdg-icon-resource     xdg-screensaver       xdg-user-dirs-update
xdg-desktop-menu      xdg-mime              xdg-settings          
xdg-email             xdg-open              xdg-user-dir          


> xdg-user-dirs-update
> find ~ -name *dirs.dirs
/home/testuser/.config/user-dirs.dirs
> ls -1 ~
Desktop
Documents
Downloads
Music
Pictures
Public
Templates
Videos
```

```
> ls -1 /run/current-system/sw/etc/xdg/autostart/
baloo_file.desktop
gmenudbusmenuproxy.desktop
kaccess.desktop
klipper.desktop
kwrited-autostart.desktop
org.kde.kdeconnect.daemon.desktop
org.kde.plasmashell.desktop
pam_kwallet_init.desktop
polkit-kde-authentication-agent-1.desktop
powerdevil.desktop
xdg-user-dirs.desktop
xembedsniproxy.desktop
> cat /run/current-system/sw/etc/xdg/autostart/xdg-user-dirs.desktop
[Desktop Entry]
Type=Application
Name=User folders update
TryExec=xdg-user-dirs-update
Exec=xdg-user-dirs-update
StartupNotify=false
NoDisplay=true

X-GNOME-Autostart-Phase=Initialization
X-KDE-autostart-phase=1
```

Plasma ignores the requirement to autostart /run/current-system/sw/etc/xdg/autostart/xdg-user-dirs.desktop

Linked discussion:  
[#222904 comment 1483124476](https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1483124476)
#221604  #222904 

### Expected behavior
The desktop file `xdg-user-dirs.desktop` is installed together with `xdg-user-dirs-update` script by package `xdg-user-dirs` sourced by all DEs, including Plasma. This desktop file is expected to be executed by DE so that `xdg-user-dirs-update` can   building the home directories.

Behavior can be disabled by [linking directories](https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-524555993) to $HOME.

### Notify maintainers
@ttuegel
@nyanloutre 
(from https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/desktops/plasma-5/default.nix#L38)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-lqx1, NixOS, 22.11 (Raccoon), 22.11.3253.eac7da7b519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222925
