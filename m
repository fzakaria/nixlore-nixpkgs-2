From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDEnlive segfault on 20.09, linked with QtQuick?
Date: Fri, 20 Nov 2020 18:07:37 +0000
Message-ID: <104397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104397
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Kdenlive segfault on 20.09:
```
[...]
Warning: duplicate custom definition of effect "wave" found. Only last one will be considered. Duplicate found in "/nix/store/cxs636dzx60mvx266ija13kcabnqjas9-kdenlive-20.08.2/share/kdenlive/effects/wave.xml"
"frei0r.alphainjection" is blacklisted
"frei0r.blend" is blacklisted
"frei0r.composition" is blacklisted
"frei0r.xfade0r" is blacklisted
Warning: duplicate custom definition of transition "affine" found. Only last one will be considered
Warning: duplicate custom definition of transition "composite" found. Only last one will be considered
Warning: duplicate custom definition of transition "dissolve" found. Only last one will be considered
Warning: duplicate custom definition of transition "frei0r.cairoaffineblend" found. Only last one will be considered
Warning: duplicate custom definition of transition "frei0r.cairoblend" found. Only last one will be considered
Warning: duplicate custom definition of transition "luma" found. Only last one will be considered
Warning: duplicate custom definition of transition "mix" found. Only last one will be considered
Warning: duplicate custom definition of transition "qtblend" found. Only last one will be considered
Warning: duplicate custom definition of transition "region" found. Only last one will be considered
Warning: duplicate custom definition of transition "slide" found. Only last one will be considered
Warning: duplicate custom definition of transition "wipe" found. Only last one will be considered
qrc:/qml/kdenliveclipmonitor.qml:1:1: plugin cannot be loaded for module "QtQuick.Controls": Cannot load library /nix/store/n2x6z4iizb2ji7wylvbizlzpdzw7xk84-qtquickcontrols2-5.12.7-bin/lib/qt-5.12.7/qml/QtQuick/Controls.2/libqtquickcontrols2plugin.so: (/nix/store/n2x6z4iizb2ji7wylvbizlzpdzw7xk84-qtquickcontrols2-5.12.7-bin/lib/qt-5.12.7/qml/QtQuick/Controls.2/libqtquickcontrols2plugin.so: undefined symbol: _ZN13QQmlDirParserC1Ev, version Qt_5_PRIVATE_API) 
     import QtQuick.Controls 2.4 
     ^
Segmentation fault (core dumped)
```
Also, I don't know why, but I can't even install back the version from 20.03, so it's very problematic for me not to have KDEnlive at all:
```
Warning: duplicate custom definition of transition "luma" found. Only last one will be considered
Warning: duplicate custom definition of transition "mix" found. Only last one will be considered
Warning: duplicate custom definition of transition "qtblend" found. Only last one will be considered
Warning: duplicate custom definition of transition "region" found. Only last one will be considered
Warning: duplicate custom definition of transition "slide" found. Only last one will be considered
Warning: duplicate custom definition of transition "wipe" found. Only last one will be considered
QGLXContext: Failed to create dummy context
Failed to create OpenGL context for format QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 24, redBufferSize -1, greenBufferSize -1, blueBufferSize -1, alphaBufferSize -1, stencilBufferSize 8, samples -1, swapBehavior QSurfaceFormat::DoubleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile) 
Aborted (core dumped)
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install `kdenlive` on 20.09
2. Run it `kdenlive`

**Notify maintainers**
Since there is no maintainer, I'll just ping the latest person that modified that file: @FRidh

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

warning: unknown setting 'extra-sandbox-paths'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(root): `"nixos-20.09.1889.58f9c4c7d3a, nixos-unstable-21.03pre252388.069f183f16c"`
 - channels(leo): `"home-manager, nixos-unstable-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104397
