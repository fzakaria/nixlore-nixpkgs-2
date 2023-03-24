From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 17:28:57 +0000
Message-ID: <222904.c1483167000@nixpkgs.nixlore.dev>
In-Reply-To: <222904@nixpkgs.nixlore.dev>
References: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1483167000
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, you are correct. 
This is what I observe for NEW user with clean home. Configuration.nix has only plasma5 enabled.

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

So, Plasma ignores the autostart of /run/current-system/sw/etc/xdg/autostart/xdg-user-dirs.desktop
