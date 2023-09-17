From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt.platformTheme = "gnome" breaks tray icon in telegram when used outside of gnome
Date: Sun, 17 Sep 2023 19:20:37 +0000
Message-ID: <255736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255736
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `qt.platformTheme` is set to `gnome`, an environment variable `QT_QPA_PLATFORMTHEME` is set to `gnome`. 

For some apps it breaks things if this setting is used outside of Gnome environment. For example, Telegram won't show its tray icon when this variable is set but Gnome isn't running.

Probably we need another option, like `qt.platformTheme = "wm"`, which would do the same job as `gnome` but won't set `QT_QPA_PLATFORMTHEME`.

For now a quick workaround is:

```nix
  environment = {
    extraInit = ''
      unset QT_QPA_PLATFORMTHEME
    '';
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255736
