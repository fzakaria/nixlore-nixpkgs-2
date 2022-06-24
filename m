From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Fri, 24 Jun 2022 16:11:53 +0000
Message-ID: <178880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Tools > Settings > General > Basic Settings > Startup
[x] Automatically launch KeePassXC at system startup
```

If set, this will create ~/.config/autostart/org.keepassxc.KeePassXC.desktop
```
[Desktop Entry]
Name=KeePassXC
GenericName=Password Manager
Exec=/nix/store/jn5pxhskvy08rnq4yfbcrsmzjpiwj09h-keepassxc-2.7.1/bin/.keepassxc-wrapped
TryExec=/nix/store/jn5pxhskvy08rnq4yfbcrsmzjpiwj09h-keepassxc-2.7.1/bin/.keepassxc-wrapped
Icon=keepassxc
StartupWMClass=keepassxc
StartupNotify=true
Terminal=false
Type=Application
Version=1.0
Categories=Utility;Security;Qt;
MimeType=application/x-keepass2;
X-GNOME-Autostart-enabled=true
X-GNOME-Autostart-Delay=2
X-KDE-autostart-after=panel
X-LXQt-Need-Tray=true
```

I noticed this by seeing `..keepassxc-wrapped-wrapped` in my process
list long after having fixed double wrapping, so grepping the home
directory turned up this persisted state.

Apply my upstream PR to effectively replace the absoloute path with the
program name.

To update the config file, unset above option, press OK, renavigate to
it, set it and press OK again.

@jonafato @turion

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178880
base-commit: 56c32427a6fa7ea32c4da7d585018c432b471d02
