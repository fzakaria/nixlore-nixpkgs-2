From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Shortcuts failed to find desktop file due to wrong letter cases
Date: Fri, 04 Jun 2021 00:31:17 +0000
Message-ID: <125592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125592
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I have `alacritty` installed through [home-manager](https://github.com/nix-community/home-manager). It works well in KDE application launcher.
But when adding keyboard shortcuts in `System Settings - Shortcuts - Add Application` and select `Alacritty`, it shows no desktop actions (A `New Terminal` action is defined in desktop file) in the right-hand-side panel, only a `_launch` is shown. Shortcut can be set, but doesn't work at all.

When selected `Alacritty` from `Add Application` popup window and press `OK` button. An error is produced in `journalctl`.
```
Jun 04 07:49:35 invar kglobalaccel5[2299]: kf.globalaccel.kglobalacceld: No desktop file found for service "alacritty.desktop"
```
Note that it is lowercase `alacritty.desktop` instead of the real file `Alacritty.desktop`. But in Shortcut Settings, it is shown as `Alacritty` everywhere. It seems something went wrong.

When hitting the shortcut. It produces some errors, and does nothing.
```
Jun 04 08:19:11 invar org.kde.ksystemstats[91501]: Could not open library 'libkdeinit5_'.
Jun 04 08:19:11 invar org.kde.ksystemstats[91501]: Cannot load library /run/current-system/sw/lib/libkdeinit5_: (/run/current-system/sw/lib/haswell/liblibkdeinit5_.so: cannot open shared object file: No such file or directory)
```
The issue can be workaround-ed by creating a lowercase desktop file with (almost) the same content.
```nix
pkgs.runCommand "alacritty-desktop" {} ''
    mkdir -p $out/share/applications
    cp ${pkgs.alacritty}/share/applications/Alacritty.desktop $out/share/applications/alacritty.desktop
    sed 's/Name=Alacritty/Name=alacritty/g' --in-place $out/share/applications/alacritty.desktop
''
```
**To Reproduce**
Steps to reproduce the behavior:
1. In `home-manager`, set `programs.alacritty.enable = true;`.
2. `System Settings - Shortcuts - Add Application`, click `Alacritty` to add.
3. Desktop actions are missing. Setting shortcut doesn't work.

**Expected behavior**
Shortcuts work like the workaround above.

**Screenshots**

Current behavior: desktop actions are missing. Shortcut can be set but never works.
![image](https://user-images.githubusercontent.com/14816024/120727318-cdebe380-c50c-11eb-8c98-7276da2da32d.png)

With workaround above: desktop actions are available. Shortcut works.

![image](https://user-images.githubusercontent.com/14816024/120727883-3ab3ad80-c50e-11eb-9b68-ddaf68133524.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@ttuegel  @turion @NixOS/qt-kde

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.11.20210601.1c2986b (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.03pre257339.83cbad92d73"`
 - channels(oxa): `"home-manager"`
 - nixpkgs: `/nix/store/ypgnj9x286v31wf3061j60vqmyq7pc45-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125592
