From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extraGSettingsOverrides does not work with GNOME extensions
Date: Tue, 14 Feb 2023 10:02:55 +0000
Message-ID: <216291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216291
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The option `services.xserver.desktopManager.gnome.extraGSettingsOverrides` does not support GNOME extensions. The issue is that extensions have a schema path in this pattern `$out/share/gnome-shell/extensions/UUID/schemas/FILE.xml`. [gnome-gsettings-overrides](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix) expects a specific path `$out/share/gsettings-schemas/NAME/glib-2.0/schemas/FILE.xml` which can be found here:
https://github.com/NixOS/nixpkgs/blob/87691eb9efe95110cb23a598eb2a2dc86e8f3e4f/pkgs/development/libraries/glib/default.nix#L280-L281

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set  `services.xserver.desktopManager.gnome.extraGSettingsOverrides = [ pkgs.gnomeExtensions.dash-to-dock ]`;
2. Build will fali with error
```console
cp: missing destination file operand after '/nix/store/f6sbvdnlhrxmxjsqpgriglla31hs6ga8-gnome-gsettings-overrides/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas'
Try 'cp --help' for more information.
```

### Expected behavior

It should also work for extensions, since these also have schemas.

### Notify maintainers

@jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216291
