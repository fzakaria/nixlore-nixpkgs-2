From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autorandr: `autorandr-kde.desktop` refers to `/usr/bin/autorandr`
Date: Mon, 10 Apr 2023 17:35:19 +0000
Message-ID: <225607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225607
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
autorandr installs two desktop files, in order to work around some xdg-autostart-generator wart: https://github.com/phillipberndt/autorandr/blob/06b341adf31f97e523e114dad2523b9be1b03209/Makefile#L69-L70

but the `-kde` file somehow does not get fixed up to refer to the store path:

```console
$ cat /run/current-system/sw/etc/xdg/autostart/autorandr-kde.desktop
[Desktop Entry]
Name=Autorandr
Comment=Automatically select a display configuration based on connected devices
Type=Application
Exec=/usr/bin/autorandr -c --default default
X-Desktop-File-Install-Version=0.26
OnlyShowIn=KDE;
$ cat /run/current-system/sw/etc/xdg/autostart/autorandr.desktop
[Desktop Entry]
Name=Autorandr
Comment=Automatically select a display configuration based on connected devices
Type=Application
Exec=/nix/store/wq1lbln3y35b2fg9pslvj7iwkm0wjjjv-autorandr-1.13.3/bin/autorandr -c --default default
X-GNOME-Autostart-Phase=Initialization
```

This causes warnings from xdg-autostart-generator on startup (and I _suspect_ prevents autorandr running automatically, though that might also be stopped by the `OnlyShowIn=KDE`, I can't remember how much of that xdg-autostart-generator implements):

```
Apr 10 17:47:59 perihelion systemd-xdg-autostart-generator[1880]: Exec binary '/usr/bin/autorandr' does not exist: No such file or directory
Apr 10 17:47:59 perihelion systemd-xdg-autostart-generator[1880]: /run/current-system/sw/etc/xdg/autostart/autorandr-kde.desktop: not generating unit, error parsing Exec= line: No such file or directory
```

### Expected behavior
Since autorandr includes an autostart file, I would like it to autostart without intervention from me.

### Notify maintainers

@coroa @globin @alexnortung

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05.20230326.5f9d1bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225607
