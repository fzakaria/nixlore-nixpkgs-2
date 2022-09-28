From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QT apps ignoring `QT_QPA_PLATFORM=wayland`
Date: Wed, 28 Sep 2022 19:18:40 +0000
Message-ID: <193381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193381
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to open any QT app in GNOME Wayland, so far I tried qt-creator, peazip and kdeconnect I get this error message:
```console
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.

(qtcreator:102989): GLib-GObject-WARNING **: 21:19:44.138: cannot register existing type 'GdkDisplayManager'

(qtcreator:102989): GLib-CRITICAL **: 21:19:44.138: g_once_init_leave: assertion 'result != 0' failed

(qtcreator:102989): GLib-GObject-CRITICAL **: 21:19:44.138: g_object_new_with_properties: assertion 'G_TYPE_IS_OBJECT (object_type)' failed
```
even though
```console
> echo $QT_QPA_PLATFORM
wayland
```
…and no graphical window of the app pops up. It works on Sway tho e.g. which is Wayland too. Is GNOME screwing with the variables?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install a QT app
2. Try to launch it in GNOME Wayland

### Expected behavior
The QT app not launching on GNOME Wayland.

### Notify maintainers
@tteggel @nyanloutre @NixOS/gnome 

### Metadata
```console
[annaaurora@LenOwO:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.11 (Raccoon), 22.11.20220924.fde244a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193381
