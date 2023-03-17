From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 17 Mar 2023 05:54:20 +0000
Message-ID: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason: `xdg-user-dirs-update` is not called upon first login of the user.

---- Background, logs and outdated stuff
Functionality ("a way to customize the xdg-user-dirs") introduced in #33282 is currently broken.

In configuration.nix, this block is not executed and directories are not made.
```
environment.etc."xdg/user-dirs.defaults".text = ''
 DESKTOP=system/desktop
 DOWNLOAD=downloads
 TEMPLATES=system/templates
 PUBLICSHARE=system/public
 DOCUMENTS=documents
 MUSIC=media/music
 PICTURES=media/photos
 VIDEOS=media/video
'';
```
gives a 22.11 system with an env like this:
```
> env|grep -i xdg_config
XDG_CONFIG_DIRS=/nix/store/vvyh020yzcxg0dsdqbvarn4d0s7v7rh2-kio-5.100.0/etc/xdg:/nix/store/hawwx7wnmzmdy3m2m44z94j20nkmi8f1-kservice-5.100.0-bin/etc/xdg:/nix/store/yx5kn3pirxa8033plq518ms0nhhn6aj2-kxmlgui-5.100.0-bin/etc/xdg:/nix/store/8wzm110kbnapg3ljk56hfb53cqhrkjc2-plasma-workspace-5.26.4.1/etc/xdg:/nix/store/rgr8aynzyyzv8a67wxld1dcbgp0m8gc7-kdelibs4support-5.100.0/etc/xdg:/nix/store/n7fjqy7pnvfpnr20w9780kybclg5c10n-baloo-5.100.0/etc/xdg:/home/user/.config/kdedefaults:/etc/xdg:/home/user/.nix-profile/etc/xdg:/etc/profiles/per-user/user/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
```
^ notice above .. /home/user/.config/kdedefaults: **/etc/xdg** :/home/user/.nix-profile/etc/xdg: .. **:/run/current-system/sw/etc/xdg**

The only file in **/etc/xdg** is **user-dirs.defaults** containing changes matching configuration.nix:
```
> cat /etc/xdg/user-dirs.defaults 
DESKTOP=system/desktop
DOWNLOAD=downloads
TEMPLATES=system/templates
PUBLICSHARE=system/public
DOCUMENTS=documents
MUSIC=media/music
PICTURES=media/photos
VIDEOS=media/video
```
However, two stock files in **/run/current-system/sw/etc/xdg/** always override it:
```
> ls /run/current-system/sw/etc/xdg/user*
/run/current-system/sw/etc/xdg/user-dirs.conf
/run/current-system/sw/etc/xdg/user-dirs.defaults
```
```
> cat /run/current-system/sw/etc/xdg/user-dirs.conf 
# This controls the behaviour of xdg-user-dirs-update which is run on user login
# You can also have per-user config in ~/.config/user-dirs.conf, or specify
# the XDG_CONFIG_HOME and/or XDG_CONFIG_DIRS to override this
#

enabled=True
<. . . snip . . .>
```
```
> cat /run/current-system/sw/etc/xdg/user-dirs.defaults 
# Default settings for user directories
#
# The values are relative pathnames from the home directory and
# will be translated on a per-path-element basis into the users locale
DESKTOP=Desktop
DOWNLOAD=Downloads
TEMPLATES=Templates
PUBLICSHARE=Public
DOCUMENTS=Documents
MUSIC=Music
PICTURES=Pictures
VIDEOS=Videos
# Another alternative is:
#MUSIC=Documents/Music
#PICTURES=Documents/Pictures
#VIDEOS=Documents/Videos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221604
