From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer: desktop file not working
Date: Thu, 26 Nov 2020 23:06:00 +0000
Message-ID: <105094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105094
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When launching Teamviewer through the desktop file, it never launches (probably core dump)

**To Reproduce**
Steps to reproduce the behavior:
1. install teamviewer through  services.teamviewer.enable = true; (needs system service)
2. launch the teamviewer shortcut in KDE menu

**Expected behavior**
Teamviewer launching ;p

**Screenshots**
![image](https://user-images.githubusercontent.com/73712874/100395996-9246fd00-3043-11eb-8514-97687603d744.png)


**Additional context**
I can launch teamviewer without issues through the command, `teamviewer`. It seems to launch a different script than the desktop file
```
[cirno@berlin:~]$ cat /nix/store/gijl12psm8qirvhj4c10j6m6b2aiwk93-system-path/bin/teamviewer
#! /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash -e
export QT_PLUGIN_PATH='/nix/store/8pb3xmqdsa6bk95pvz171k2ni6x6jwfj-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/g43qdg33f67jsya9vlddp76aaf8yz9gf-qtsvg-5.14.2-bin/lib/qt-5.14.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/f1nvbwf11s0saf58y59k0qjdc9jfsgcp-qtdeclarative-5.14.2-bin/lib/qt-5.14.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/f1nvbwf11s0saf58y59k0qjdc9jfsgcp-qtdeclarative-5.14.2-bin/lib/qt-5.14.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/xvvhcdssfswzvgm4xd8bxnqkn58pjnha-qtquickcontrols-5.14.2/lib/qt-5.14.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/48bwwm2cq1gg5p44p3m266wjkp9qmcwb-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/48bwwm2cq1gg5p44p3m266wjkp9qmcwb-qtwayland-5.14.2-bin/lib/qt-5.14.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/svmcann01fjr9y31w22jf3qz8amlx4sa-qtmultimedia-5.14.2-bin/lib/qt-5.14.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/svmcann01fjr9y31w22jf3qz8amlx4sa-qtmultimedia-5.14.2-bin/lib/qt-5.14.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/ybh1dcqd763fnyd7xha91wpz4x51hdqv-qtlocation-5.14.2-bin/lib/qt-5.14.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/ybh1dcqd763fnyd7xha91wpz4x51hdqv-qtlocation-5.14.2-bin/lib/qt-5.14.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/bx324iwjcax9f4p7sh60w1fy77k7rw76-qtsensors-5.14.2-bin/lib/qt-5.14.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/bx324iwjcax9f4p7sh60w1fy77k7rw76-qtsensors-5.14.2-bin/lib/qt-5.14.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/vsdp5k758q5a0rh3p8qdh32l1q0k8fn1-qtwebchannel-5.14.2-bin/lib/qt-5.14.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
exec -a "$0" "/nix/store/x36gdvxg2wsmnmz0qa7phy2x62f6kmlk-teamviewer-15.8.3/bin/.teamviewer-wrapped"  "$@"

[cirno@berlin:~]$ cat /nix/store/x36gdvxg2wsmnmz0qa7phy2x62f6kmlk-teamviewer-15.8.3/share/teamviewer/tv_bin/script/teamviewer
#! /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash -e
export LD_LIBRARY_PATH='/nix/store/56iqvz2s03ig407qa7h9si4nbwc067hz-libXrandr-1.5.2/lib:/nix/store/8lfnjk923yvf1q296hj3pgal1y58hl33-libX11-1.6.12/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
exec -a "$0" "/nix/store/x36gdvxg2wsmnmz0qa7phy2x62f6kmlk-teamviewer-15.8.3/share/teamviewer/tv_bin/script/.teamviewer-wrapped"  "$@"

[cirno@berlin:~]$ /nix/store/x36gdvxg2wsmnmz0qa7phy2x62f6kmlk-teamviewer-15.8.3/share/teamviewer/tv_bin/script/teamviewer

Init...
CheckCPU: SSE2 support: yes
Checking setup...
Launching TeamViewer ...
Launching TeamViewer GUI ...
Aborted (core dumped)
```

**Notify maintainers**
@jagajaga (dasuxullebt not active anymore?)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.16, NixOS, 20.09.1469.13d0c311e3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201020_e0ca98c`
 - channels(root): `"nixos-20.09.1469.13d0c311e3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105094
