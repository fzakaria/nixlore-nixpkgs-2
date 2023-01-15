From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QT_PLUGIN_PATH is broken, Qt6 applications can't find adwaita-qt
Date: Sun, 15 Jan 2023 12:06:52 +0000
Message-ID: <210891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210891
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After https://github.com/NixOS/nixpkgs/pull/182580, I have set:
```
  qt = {
    enable = true;
    style = "adwaita";
    platformTheme = "gnome";
  };
```
But any qt6 application says:  `QApplication: invalid style override 'adwaita' passed, ignoring it.`
This is definitly related to QT_PLUGIN_PATH, because if I export QT_PLUGIN_PATH like this:
```
QT_PLUGIN_PATH=/nix/store/v2w2xragrciibdgjkkdjmr0vmmgb34lz-adwaita-qt-1.4.1/lib/qt-6/plugins
```
Everthing works fine.

### Steps To Reproduce
Open any qt6 app

### Notify maintainers
 @bobby285271 @hedning @jtojnar @dasj19 @maxeaubrey @linsui

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.3-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230111.6c8644f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(quantmint): `""`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210891
