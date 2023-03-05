From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qt6.wrapQtAppsHook` doesn't add `qtwayland` to `QT_PLUGIN_PATH`
Date: Sun, 05 Mar 2023 18:30:16 +0000
Message-ID: <219724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219724
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Strictly not a bug but QT6 applications don't run natively on Wayland while QT5 does.
This is because the QT5 wrapper script adds `qtwayland` to `QT_PLUGIN_PATH` but QT6's doesn't.
```sh-session
$ nix why-depends nixpkgs#qt6.wrapQtAppsHook nixpkgs#qt6.qtwayland
this path will be fetched (0.94 MiB download, 6.27 MiB unpacked):
  /nix/store/2ipm79yag9wk6vm99gcipn1yig6pwdsx-qtwayland-6.4.2
'flake:nixpkgs#qt6.wrapQtAppsHook' does not depend on 'flake:nixpkgs#qt6.qtwayland'
```
### Steps To Reproduce
The following command returns nothing:
```sh-session
$ cat $(which <QT6 application>) | grep qtwayland
```
### Expected behavior
`wrapQtAppsHook` should depend on `qtwayland` like with Qt5 and should be added to `QT_PLUGIN_PATH`.
```sh-session
$ nix why-depends nixpkgs#libsForQt5.qt5.wrapQtAppsHook nixpkgs#libsForQt5.qt5.qtwayland
/nix/store/2fh9czcdfxfpdwr36zgyp58q2q326fxs-wrap-qt5-apps-hook
└───/nix/store/pfyknhahjbnglqiyxkdg1xpq8pi9rrs4-qtwayland-5.15.8-dev
    └───/nix/store/1bzzap06qa5ywr37538f2i4qggh2q177-qtwayland-5.15.8-bin
```
```sh-session
$ cat $(which mgba-qt) | grep wayland
QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/ijydh84zxhny22sdkad9m8fqmmcyi9c0-qtwayland-5.15.8-bin/lib/qt-5.15.8/plugins'':'/':'}
QT_PLUGIN_PATH='/nix/store/ijydh84zxhny22sdkad9m8fqmmcyi9c0-qtwayland-5.15.8-bin/lib/qt-5.15.8/plugins'$QT_PLUGIN_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH/':''/nix/store/ijydh84zxhny22sdkad9m8fqmmcyi9c0-qtwayland-5.15.8-bin/lib/qt-5.15.8/qml'':'/':'}
QML2_IMPORT_PATH='/nix/store/ijydh84zxhny22sdkad9m8fqmmcyi9c0-qtwayland-5.15.8-bin/lib/qt-5.15.8/qml'$QML2_IMPORT_PATH
```
### Notify maintainers
@milahu @NickCao (Maintainers from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/qtModule.nix#L85)

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230225.b1f87ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219724
