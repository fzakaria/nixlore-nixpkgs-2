From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE clipboard manager crashes
Date: Tue, 23 Nov 2021 20:30:47 +0000
Message-ID: <147179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147179
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating my install to `nixos-unstable`, I got a new version of KDE Plasma. Now the clipboard tool in the task bar refuses to run (see screenshot).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS unstable with KDE Plasma
2. Click clipboard icon in taskbar

### Expected behavior
The clipboard tool runs normally.

### Screenshots
![image](https://user-images.githubusercontent.com/1756811/143097526-c7397629-e9af-40df-b79b-6a0848e39444.png)

### Additional context
When clicking the button to copy the error log, this is given:
```
file:///nix/store/9i3nw30nk78ykgn7ycshiv4km1vj80vm-plasma-workspace-5.23.3/share/plasma/plasmoids/org.kde.plasma.clipboard/contents/ui/clipboard.qml:111:13: Type BarcodePage unavailable

file:///nix/store/9i3nw30nk78ykgn7ycshiv4km1vj80vm-plasma-workspace-5.23.3/share/plasma/plasmoids/org.kde.plasma.clipboard/contents/ui/BarcodePage.qml:15:1: plugin cannot be loaded for module "org.kde.prison": Cannot load library /nix/store/08imsza6j07vszwnaaayq4j84xa5vkk0-prison-5.87.0/lib/qt-5.15.3/qml/org/kde/prison/libprisonquickplugin.so: (/nix/store/08imsza6j07vszwnaaayq4j84xa5vkk0-prison-5.87.0/lib/qt-5.15.3/qml/org/kde/prison/libprisonquickplugin.so: undefined symbol: _ZN6Prison15AbstractBarcode7setDataERK10QByteArray)
```
Plasma version: 5.23.3
KDE Frameworks: 5.87.0
Qt version: 5.15.3
Kernel: 5.15.2
Graphic platform: X11

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(niko): `"agenix"`
 - channels(root): `"nixos-21.11pre332033.715f6341195, android, nix-ld"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147179
