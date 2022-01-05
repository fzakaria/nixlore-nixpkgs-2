From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strawberry complains about missing gstreamer plugins
Date: Wed, 05 Jan 2022 13:15:33 +0000
Message-ID: <153595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153595
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I play for example an AAC, strawberry complains about missing gstreamer plugins. A window pops open with the following text: `Your GStreamer installation is missing a plug-in.`

### Steps To Reproduce

1. Launch `strawberry`
2. Play an AAC

### Expected behavior
The AAC plays just fine.

### Additional context
I pretty much just replaced `clementine` by `strawberry` in my config, and this started happening. So this must be some sort of regression introduced in `strawberry` (measured against `clementine). 

It seems that the relevant environment variable is set, e. g. `cat $(which strawberry)` yields:

```bash
#! /nix/store/v1d8l3zqnia3hccqd0701szhlx22g54z-bash-5.1-p8/bin/bash -e
export QT_PLUGIN_PATH='/nix/store/x1fz50dh6rx4j9d14janskz9k40hvdd8-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/klndbrk30iyhl0qlpywmh0kl7q063ff3-qtsvg-5.15.3-bin/lib/qt-5.15.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/b00qwr898dzfh4nlycnz2ykbhh9hswnz-qtdeclarative-5.15.3-bin/lib/qt-5.15.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/b00qwr898dzfh4nlycnz2ykbhh9hswnz-qtdeclarative-5.15.3-bin/lib/qt-5.15.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/pvrr4pj1s71qc3c472cndsaz539z107i-qttools-5.15.3-bin/lib/qt-5.15.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/qvk2shxd7wn2kdb7973m4wxhh5va9fq4-qtquickcontrols-5.15.3/lib/qt-5.15.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/jm7lbak2lxjmpf80d07xl2gwg35dwlz2-qtwayland-5.15.3-bin/lib/qt-5.15.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/jm7lbak2lxjmpf80d07xl2gwg35dwlz2-qtwayland-5.15.3-bin/lib/qt-5.15.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export GST_PLUGIN_SYSTEM_PATH_1_0='/nix/store/9rrbrpry15ax34azabdvnq64bmddwlqn-gstreamer-1.18.4/lib/gstreamer-1.0:/nix/store/i6f49m56lbpbh1hh5bap4byv6361ml4b-gst-plugins-base-1.18.4/lib/gstreamer-1.0:/nix/store/gfd9d2rbdacw2g47slg976fj1pa1g266-gst-plugins-good-1.18.4/lib/gstreamer-1.0:/nix/store/5kvwi17mvxidb2b50iwzz6v8pys593xx-gst-plugins-ugly-1.18.4/lib/gstreamer-1.0:/nix/store/9rrbrpry15ax34azabdvnq64bmddwlqn-gstreamer-1.18.4/lib/gstreamer-1.0:/nix/store/i6f49m56lbpbh1hh5bap4byv6361ml4b-gst-plugins-base-1.18.4/lib/gstreamer-1.0:/nix/store/gfd9d2rbdacw2g47slg976fj1pa1g266-gst-plugins-good-1.18.4/lib/gstreamer-1.0:/nix/store/5kvwi17mvxidb2b50iwzz6v8pys593xx-gst-plugins-ugly-1.18.4/lib/gstreamer-1.0'${GST_PLUGIN_SYSTEM_PATH_1_0:+':'}$GST_PLUGIN_SYSTEM_PATH_1_0
export GIO_EXTRA_MODULES='/nix/store/8sx0dm1nd1mfnpqxmw6y6k5lry6rg13k-glib-networking-2.70.0/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export XDG_DATA_DIRS='/nix/store/4j1zwgfsv8cz7xfi1hmg380gfzvh6ysx-strawberry-1.0.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec -a "$0" "/nix/store/4j1zwgfsv8cz7xfi1hmg380gfzvh6ysx-strawberry-1.0.0/bin/.strawberry-wrapped"  "$@"
```

### Notify maintainers
@peterhoeg

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - channels(wucke13): `"nixpkgs-unstable-19.09pre170896.6e5caa3f8ac, nixos-unstable-small-19.03pre161392.50bb0afa7ce, nixos-unstable-21.03pre246062.420f89ceb26"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153595
