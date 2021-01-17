From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fctix5 does not work in qt programs
Date: Sun, 17 Jan 2021 13:27:31 +0000
Message-ID: <109631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109631
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

fcitx5 does not emerge after pressed `Ctrl` + `Space` in qt applications.

Relevant information from `fcitx5-diagnose`:
```
**Cannot find fcitx5 input method module for Qt5.**
```**Additional context**

IIUC, fcitx5-qt should provide usr/lib/qt/plugins/platforminputcontexts/libfcitx5platforminputcontextplugin.so as a qt plugin. However, the current output does not contain this file:
```
/nix/store/xaxdimay7izbr66kkfm26qwyw0zwb08q-fcitx5-qt-5.0.1
├── include
│   └── Fcitx5Qt5
│       ├── Fcitx5Qt5DBusAddons
│       │   ├── fcitx5qt5dbusaddons_export.h
│       │   ├── fcitxqtcontrollerproxy.h
│       │   ├── fcitxqtdbustypes.h
│       │   ├── fcitxqtinputcontextproxy.h
│       │   ├── fcitxqtinputmethodproxy.h
│       │   └── fcitxqtwatcher.h
│       ├── fcitx5qt5dbusaddons_version.h
│       ├── fcitx5qt5widgetsaddons_version.h
│       └── Fcitx5QtWidgetsAddons
│           ├── fcitx5qt5widgetsaddons_export.h
│           ├── fcitxqtconfiguifactory.h
│           ├── fcitxqtconfiguiplugin.h
│           ├── fcitxqtconfiguiwidget.h
│           ├── fcitxqti18nhelper.h
│           └── fcitxqtkeysequencewidget.h
├── lib
│   ├── cmake
│   │   ├── Fcitx5Qt5DBusAddons
│   │   │   ├── Fcitx5Qt5DBusAddonsConfig.cmake
│   │   │   ├── Fcitx5Qt5DBusAddonsConfigVersion.cmake
│   │   │   ├── Fcitx5Qt5DBusAddonsTargets.cmake
│   │   │   └── Fcitx5Qt5DBusAddonsTargets-release.cmake
│   │   └── Fcitx5Qt5WidgetsAddons
│   │       ├── Fcitx5Qt5WidgetsAddonsConfig.cmake
│   │       ├── Fcitx5Qt5WidgetsAddonsConfigVersion.cmake
│   │       ├── Fcitx5Qt5WidgetsAddonsTargets.cmake
│   │       └── Fcitx5Qt5WidgetsAddonsTargets-release.cmake
│   ├── fcitx5
│   │   ├── libexec
│   │   │   └── fcitx5-qt5-gui-wrapper
│   │   └── qt5
│   │       └── libfcitx-quickphrase-editor5.so
│   ├── libFcitx5Qt5DBusAddons.so -> libFcitx5Qt5DBusAddons.so.1
│   ├── libFcitx5Qt5DBusAddons.so.1 -> libFcitx5Qt5DBusAddons.so.5.0.1
│   ├── libFcitx5Qt5DBusAddons.so.5.0.1
│   ├── libFcitx5Qt5WidgetsAddons.so -> libFcitx5Qt5WidgetsAddons.so.2
│   ├── libFcitx5Qt5WidgetsAddons.so.2 -> libFcitx5Qt5WidgetsAddons.so.5.0.1
│   └── libFcitx5Qt5WidgetsAddons.so.5.0.1
└── share
    └── locale
        ├── ca
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── da
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── de
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── es
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── fr
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── he
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── ja
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── ko
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── ru
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        ├── zh_CN
        │   └── LC_MESSAGES
        │       └── fcitx5-qt.mo
        └── zh_TW
            └── LC_MESSAGES
                └── fcitx5-qt.mo

35 directories, 41 files
```
**Notify maintainers**

@poscat0x04

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 21.03.20210115.b3616bd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(berberman): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - libsForQt5.fcitx5-qt
  - libsForQt512.fcitx5-qt
  - libsForQt514.fcitx5-qt
  - fcitx5-chinese-addons
  - fcitx5-with-addons
  - fcitx5-configtool
# a list of nixos modules affected by the problem
module:
  - i18n.inputMethod
  - i18n.inputMethod.fcitx5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109631
