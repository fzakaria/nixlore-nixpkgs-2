From: "stfnx" <stfnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.night-theme-switcher
Date: Mon, 04 Sep 2023 17:30:37 +0000
Message-ID: <253295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253295
X-GitHub-Login: stfnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing the Gnome extension, it can't be activated. Neither through the GUI (Extensions app) nor by manually adding it via dconf to `org/gnome/shell/enabled-extensions`. The GUI shows this error message:
```
# Message manually typed and translated from german

GLib.FileError: File "/etc/profiles/per-user/stfnx/share/gnome-
 shell/extensions/nighttheme
[switcher@romainvigier.fr](mailto:switcher@romainvigier.fr)/schemas/gschemas.compiled" could not be
 opened: open() failed: No such file or directory
```
When clicking the button for the extension settings, a longer trace shows up:
```
GLib.FileError: Datei »/etc/profiles/per-user/stfnx/share/gnome-shell/extensions/nightthemeswitcher@romainvigier.fr/schemas/gschemas.compiled« konnte nicht geöffnet werden: open() ist gescheitert: No such file or directory

Stack trace:
  getSettings@resource:///org/gnome/Shell/Extensions/js/misc/extensionUtils.js:228:31
  SchedulePage@/etc/profiles/per-user/stfnx/share/gnome-shell/extensions/nightthemeswitcher@romainvigier.fr/preferences/SchedulePage.js:22:41
  fillPreferencesWindow@/etc/profiles/per-user/stfnx/share/gnome-shell/extensions/nightthemeswitcher@romainvigier.fr/prefs.js:50:9
  _init@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:27:29
  ExtensionPrefsDialog@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:10:4
  OpenExtensionPrefsAsync@resource:///org/gnome/Shell/Extensions/js/extensionsService.js:124:33
  async*_handleMethodCall@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:373:35
  _wrapJSObject/<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:408:34
  run@resource:///org/gnome/Shell/Extensions/js/dbusService.js:186:20
  main@resource:///org/gnome/Shell/Extensions/js/main.js:22:13
  run@resource:///org/gnome/gjs/modules/script/package.js:206:19
  start@resource:///org/gnome/gjs/modules/script/package.js:190:8
  @/nix/store/929fwsrap4bswradh8svr3zwpkwl3rzm-gnome-shell-44.2/share/gnome-shell/.org.gnome.Shell.Extensions-wrapped:7:17
```
### Steps To Reproduce
1. Install the package `gnomeExtensions.night-theme-switcher`. I did it with home-manager like this:
```
home.packages = with pkgs.gnomeExtensions; [ night-theme-switcher ];
```
### Expected behavior
I should be able to activate and use the extension.

### Additional context
- I installed some other extensions in the same way and I can enable them through GUI and dconf with no problems at all.
- The file in error msg does not exist. There is only one file in the `schemas` dir called `org.gnome.shell.extensions.nightthemeswitcher.gschema.xml`

### Notify maintainers
@piegamesde

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.20230829.2ab91c8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253295
