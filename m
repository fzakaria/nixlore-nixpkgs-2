From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QT6 applications: Plugin uses incompatible Qt library
Date: Sun, 23 Apr 2023 12:48:55 +0000
Message-ID: <227795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227795
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since https://github.com/NixOS/nixpkgs/pull/211003, if a qt style is set, like this:
```nix
 qt = {
    enable = true;
    style = "adwaita-dark";
    platformTheme = "gnome";
  };
```
Any qt6 application spams:
```
qt.core.plugin.loader: In /nix/store/81b547d9lpnpnh88b3qqbm2rxvcx6q3f-qgnomeplatform-0.8.4/lib/qt-5.15.8/plugins/platformthemes/libqgnomeplatformtheme.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
qt.core.plugin.loader: In /nix/store/hx5an8pji6dcg7ax3jgmsmj644z7jgv3-adwaita-qt-1.4.1/lib/qt-5.15.8/plugins/styles/adwaita.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
```
### Steps To Reproduce
1, Set a QT style or a platformtheme
2. Open any qt6 app, like qalculate-qt

### Additional context
This is probably caused by the [usage of QT_PLUGIN_PATH](https://github.com/NixOS/nixpkgs/blob/6c43a3495a11e261e5f41e5d7eda2d71dae1b2fe/nixos/modules/config/qt.nix#L113), that includes both qt5 and qt6 plugins. A possible solution could be to use two [qt.conf](https://doc.qt.io/qt-6/qt-conf.html) files, specifically a [qt6.conf](https://doc.qt.io/qt-6/qt-conf.html#how-to-deal-with-parallel-installations-of-older-qt-versions) file only for qt6 plugins and a qt.conf  for qt5.

### Notify maintainers

 @lilyinstarlight @romildo @NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12, NixOS, 23.05 (Stoat), 23.05.20230422.6c43a34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227795
