From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 14:49:54 +0000
Message-ID: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Feature request
Implement two NixOS options to control the xdg-user-dir in a better way. 
Packages affected: [xdg-user-dirs](https://github.com/NixOS/nixpkgs/pkgs/tools/X11/xdg-user-dirs/default.nix)

## Issue description
At current point system owner has no control over xdg-dir specification, commonly known as "~/Documents, Videos, Music.." directories in home directory. Currently by default the (edit:) `xdg-user-dirs-update` script must be manually invoked, which contradicts with xdg-dir specification. At same time, I assume not everyone wants to get these directories in his home directory and hence its not invoked. However since (edit:) `xdg-user-dirs-update` script is still not masked, any application or user can call it and recreate at any random point.

To address the issue, I suggest two NixOS options:
1. option that controls xdg-user-dir, suggested name: "xdg.dirs", accepts variable of type string. 
- If "full", it either creates a service that starts during user login and calls (edit:) `xdg-user-dirs-update` script; or it should symlink (edit:) `xdg-user-dirs-update` script into the "/run/current-system/sw/etc/xdg/autostart/". Both ways will result in a call to (edit:) `xdg-user-dirs-update` script, which would rebuild all home directories to specification.
- If "desktop_only", same as enabled, but causes it just create the bare minimum - the "Desktop" directory instead of whole directory tree.
- If "disabled", then (edit:) `xdg-user-dirs-update` script from package "xdg-user-dirs" should be renamed to something else and (edit:) `xdg-user-dirs-update` instead output a text message about this option and quit. This completely prevents rebuilding of xdg dirs structure in user home.

All desktops should set default of this to "desktop_only", otherwise "disabled".


2. option to customize default directory names, "xdg.dirsDefault", accepts variable of type string.
With one check, the content in the string can be linked to existing expression (https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-524555993) `environment.etc."xdg/user-dirs.defaults".text`.

The check is if its an empty string, that should produce no output and be ignored; hence default upstream home directory files  from "xdg-user-dirs" will be used.

## Example of options and implementation
All option names are suggested.

1. xdg.dirs = "full" / "desktop_only" / "disabled";
type: string
default: "desktop_only"
example: xdg.dirs-update="full"

4. xdg.dirsDefault=''  '';
type: string
default: '''';
example: xdg.dirs-default=''
 DESKTOP=system/desktop
 DOWNLOAD=downloads
 TEMPLATES=system/templates
 PUBLICSHARE=system/public
 DOCUMENTS=documents
 MUSIC=media/music
 PICTURES=media/photos
 VIDEOS=media/video
 '';

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222904
