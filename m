From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Wed, 13 Jul 2022 14:09:26 +0000
Message-ID: <177530.c1183275076@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1183275076
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao ~~this looks like a bug in your patch for cmake in qt6~~
edit:
sorry for the noise, this is an upstream bug in qtdeclarative-6.3.1/src/qml/Qt6QmlMacros.cmake

/nix/store/4y3ag0gkg382is1rkzldr8b379wpfp74-qtdeclarative-6.3.1-dev/lib/cmake/Qt6Qml/Qt6QmlMacros.cmake

function(_qt_internal_scan_qml_imports target imports_file_var when_to_scan)

```
_qt_additional_packages_prefix_paths =
...
/nix/store/4y3ag0gkg382is1rkzldr8b379wpfp74-qtdeclarative-6.3.1-dev/lib/cmake
/nix/store/j4ik6hsadspyc27qxjh7j9s5rfn8dyri-qtdeclarative-6.3.1/lib/cmake
...
```

but these paths should not have the `/lib/cmake` suffix

also, this foreach loop is broken:

```cmake
# /nix/store/4y3ag0gkg382is1rkzldr8b379wpfp74-qtdeclarative-6.3.1-dev/lib/cmake/Qt6Qml/Qt6QmlMacros.cmake

foreach(root IN ITEMS "/nix/store/j4ik6hsadspyc27qxjh7j9s5rfn8dyri-qtdeclarative-6.3.1;${_qt_additional_packages_prefix_paths}")
```

this gives only one iteration with `root = /nix/store/j4ik6hsadspyc27qxjh7j9s5rfn8dyri-qtdeclarative-6.3.1;/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/cmake;/nix/store/rnrhx246in8a9gzd3xlg8hk0sj1fjxwf-hook/lib/cmake;/nix/store/9yr1ay52lrf8v5ah84xxhwm8dan1x5qf-hook/lib/cmake;........`

fix: remove quotes from _qt_additional_packages_prefix_paths

```cmake
foreach(root IN ITEMS "/nix/store/j4ik6hsadspyc27qxjh7j9s5rfn8dyri-qtdeclarative-6.3.1" ${_qt_additional_packages_prefix_paths})
```

status: basic pyqt stuff is working in my [pyqt6-cmake-test](https://github.com/milahu/nixpkgs/tree/pyqt6-cmake-test) branch

broken: qml. see `python3.pkgs.pyqt6_test` &rarr; `bin/pyqt6-test-qml`

```
$ QT_PLUGIN_PATH= /nix/store/p3gcyd55krk7psc2mw6k1ni0990z5y7i-python3.10-pyqt6-test-0.0.1/bin/pyqt6-test-qml

loading qml: /nix/store/p3gcyd55krk7psc2mw6k1ni0990z5y7i-python3.10-pyqt6-test-0.0.1/lib/python3.10/site-packages/pyqt6_test/pyqt6_test_qml.qml
QQmlApplicationEngine failed to load component
file:///nix/store/p3gcyd55krk7psc2mw6k1ni0990z5y7i-python3.10-pyqt6-test-0.0.1/lib/python3.10/site-packages/pyqt6_test/pyqt6_test_qml.qml: module "QtQml.WorkerScript" is not installed
```

todo: use `strace` to debug the loading of `/QtQml/WorkerScript"`
why is pyqt looking in `/lib/qt-5.15.3/qml/` when it should be `/lib/qt-6.3.1/qml/`?
what exactly are pyqt's search paths? $PATH?
qt-5.15.3 is the qt of my system (kde desktop)
&rarr; QML2_IMPORT_PATH

fix for `module "QtQml.WorkerScript" is not installed`:

> ```QT_PLUGIN_PATH= QML2_IMPORT_PATH=/nix/store/0s6mjmcghpdq2aqgy1z2fwng8mz5s2rw-qtdeclarative-6.3.1/lib/qt-6/qml /nix/store/p3gcyd55krk7psc2mw6k1ni0990z5y7i-python3.10-pyqt6-test-0.0.1/bin/pyqt6-test-qml```

~~but still no gui : (~~ fixed. was a bug in my demo code
