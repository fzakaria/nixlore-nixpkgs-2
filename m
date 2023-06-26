From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Mon, 26 Jun 2023 11:08:15 +0000
Message-ID: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting `QT_QPA_PLATFORMTHEME=qt5ct` or `QT_QPA_PLATFORMTHEME=qt6ct` and `QT_STYLE_OVERRIDE=kvantum` is not working. This is what happens when I run the `qt6ct` application via command-line:
```console
$ qt6ct
QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: qt6ct-style, Windows, Fusion
Configuration path: "/home/thiagoko/.config/qt6ct"
# ...
```
However doing the same and running `qt5ct` works as expected. I am assuming we are missing a wrap or something here.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p qt6Packages.qtstyleplugin-kvantum qt6ct`
2. Run `export QT_QPA_PLATFORMTHEME=qt6ct` `export QT_STYLE_OVERRIDE=kvantum`
3. Run `qt6ct`

### Expected behavior
`qt6ct` should work correctly and you should see `kvantum` styles in the `Style` dropdown.

### Screenshots

- qt5ct
![2023-06-26_12-05-18-screenshot](https://github.com/NixOS/nixpkgs/assets/844343/5af379ad-b605-46a9-987b-63a661e6ca71)

- qt6ct
![2023-06-26_11-58-28-screenshot](https://github.com/NixOS/nixpkgs/assets/844343/74615679-d1ac-46ab-982a-920adfb00fbc)

Ignore the `The application is not configured correctly`. This happens because of the `QT_STYLE_OVERRIDE=kvantum`, and while this is not recommended by `qt6ct` [it is recommended by `kvantum`](https://github.com/tsujan/Kvantum/blob/master/Kvantum/INSTALL.md).

### Additional context
I am using the [qt module in Home-Manager](https://github.com/nix-community/home-manager/blob/master/modules/misc/qt.nix), but in case of issues in the module I am happily to port any fixes to it.

### Notify maintainers

- kvantum maintainers: @romildo @Scrumplex

- qt6ct maintainers: @Flakebi @Scrumplex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4-zen1, NixOS, 23.11 (Tapir), 23.11.20230623.3ae20aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/h26619k1aq8xj025905p5qqsxj8xdcmm-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239909
