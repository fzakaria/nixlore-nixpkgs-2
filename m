From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: switch to using qt5
Date: Sat, 12 Aug 2023 15:02:00 +0000
Message-ID: <248367.c1675953650@nixpkgs.nixlore.dev>
In-Reply-To: <248367@nixpkgs.nixlore.dev>
References: <248367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248367#issuecomment-1675953650
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interesting thing seems to be that my local from source qt6 build that is broken outputs:
```
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Qt warning: QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix 
Starting main loop...
```
and the anki-bin build outputs:
```
Anki starting...
Initial setup...
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Wayland support is disabled by default due to bugs:
https://github.com/ankitects/anki/issues/1767
You can force it on with an env var: ANKI_WAYLAND=1
Qt warning: In /nix/store/0iz805kz4qxnxapfd7wxms53gl2c8bbz-qtwayland-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqwayland-xcomposite-egl.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/0iz805kz4qxnxapfd7wxms53gl2c8bbz-qtwayland-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqwayland-egl.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/0iz805kz4qxnxapfd7wxms53gl2c8bbz-qtwayland-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqwayland-generic.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/0iz805kz4qxnxapfd7wxms53gl2c8bbz-qtwayland-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqwayland-xcomposite-glx.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqoffscreen.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqminimalegl.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqlinuxfb.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqvnc.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqminimal.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqeglfs.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqxcb.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platformthemes/libqgtk3.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platformthemes/libqxdgdesktopportal.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/qplssa4qbxpy8l5r34l4lr0ikrrh9fh3-qtvirtualkeyboard-5.15.9/lib/qt-5.15.9/plugins/platforminputcontexts/libqtvirtualkeyboardplugin.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/xcbglintegrations/libqxcb-glx-integration.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/xcbglintegrations/libqxcb-egl-integration.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/clz57sw7rjyvisyaf3sspikbmws1k5br-breeze-qt5-5.27.7-bin/lib/qt-5.15.9/plugins/styles/breeze.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/jbvqyq4sji8did4gxbs8canbdh89crkh-kiconthemes-5.108.0-bin/lib/qt-5.15.9/plugins/iconengines/KIconEnginePlugin.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/7smr5dlpzciipv32aayyrs1pn2li2qhn-qtsvg-5.15.9-bin/lib/qt-5.15.9/plugins/iconengines/libqsvgicon.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/7smr5dlpzciipv32aayyrs1pn2li2qhn-qtsvg-5.15.9-bin/lib/qt-5.15.9/plugins/imageformats/libqsvg.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/imageformats/libqgif.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/imageformats/libqjpeg.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/imageformats/libqico.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/5jlgc8r81sxfcfk1amjaw5gw3l27lv65-qtwebengine-5.15.13-bin/lib/qt-5.15.9/plugins/imageformats/libqpdf.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Starting main loop...
mpv not found, reverting to mplayer
```

So maybe there is something upstream that didn't fully switch to qt6 yet and that may be the reason our version is broken.

Edit: Also I'm running Plasma5 on Wayland with XWayland if that is relevant.
