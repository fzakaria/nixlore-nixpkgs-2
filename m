From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor aborts when started
Date: Sun, 02 Aug 2020 10:41:59 +0000
Message-ID: <93956.c667657602@nixpkgs.nixlore.dev>
In-Reply-To: <93956@nixpkgs.nixlore.dev>
References: <93956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93956#issuecomment-667657602
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so if you want to look further into this, my log shows:
```
QFactoryLoader::QFactoryLoader() looking at "/nix/store/7bkrw9385g1h5zlmdzxr0184zkcs6296-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so"
  1 Found metadata in lib /nix/store/7bkrw9385g1h5zlmdzxr0184zkcs6296-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so
```

My cq-editor wrapper has:
```
[nix-shell:~]$ cat $(which cq-editor)
#! /nix/store/58in3hsawf6g1adx99sphi460nzmaqxq-bash-4.4-p23/bin/bash -e
export QT_PLUGIN_PATH='/nix/store/7bkrw9385g1h5zlmdzxr0184zkcs6296-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/gzw5hx0qp47ygn9kmyhgx2k4k52092cw-qtsvg-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/blsgzgs3ny6jdgp036rv6j3wh3hfjy4z-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/blsgzgs3ny6jdgp036rv6j3wh3hfjy4z-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/5cip2504lmh94x4g7srwwjv8s7cvb30a-qtquickcontrols-5.12.7/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/1dl6kziv997nwp36nk51xd1i49ig5n55-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/1dl6kziv997nwp36nk51xd1i49ig5n55-qtwayland-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
exec -a "$0" "/nix/store/dzpaw7whinw8pjmfs09wca76148xayjn-cq-editor-0.1.1/bin/.cq-editor-wrapped_"  "$@"
```

Is your cq-editor wrapper the same as mine? In particular that `QT_PLUGIN_PATH` line? And those store paths exist and contain `platforms/libqxcb.so`?
