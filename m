From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cinnamon: cinnamon-menu-editor broken
Date: Thu, 09 Jun 2022 14:30:42 +0000
Message-ID: <177041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177041
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
cinnamon-menu-editor does not work at all.

Trying to edit an entry with properties results in traceback:
```
Traceback (most recent call last):
  File "/nix/store/6v3bvw0d5pk3851fpadv3gnas1bfj56c-cinnamon-common-5.2.0/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py", line 424, in <module>
    Main()
  File "/nix/store/6v3bvw0d5pk3851fpadv3gnas1bfj56c-cinnamon-common-5.2.0/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py", line 351, in __init__
    editor = LauncherEditor(self.orig_file, self.launcher_cb)
  File "/nix/store/6v3bvw0d5pk3851fpadv3gnas1bfj56c-cinnamon-common-5.2.0/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py", line 61, in __init__
    self.builder.add_from_file(self.ui_file)
gi.repository.GLib.GError: gtk-builder-error-quark: /nix/store/6v3bvw0d5pk3851fpadv3gnas1bfj56c-cinnamon-common-5.2.0/share/cinnamon/cinnamon-desktop-editor/launcher-editor.ui:70:1 Invalid object type 'XAppIconChooserButton' (6)
```
Trying to edit a desktop file results in dbus error
![Screenshot_2022-06-09_16-25-48](https://user-images.githubusercontent.com/66107/172871066-9df01e2b-2847-4615-8dff-e61567c712b4.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. run cinnamon-menu-editor

### Expected behavior
Editing entries should work. Adding new ones,

### Notify maintainers
@mkg20001

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(poelzi): `"home-manager-21.11, nixos-21.11.337422.3c5ae9be1f1"`
 - channels(root): `"nixos-21.11.335665.0f316e4d72d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177041
