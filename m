From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Sun, 10 Jul 2022 07:04:49 +0000
Message-ID: <177530.c1179670428@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1179670428
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> getting weird parse errors

good news, that was the debug output

bug was in the output path, so the CMakeLists.txt files were in the wrong location
so cmake said this for all subdirs:
```
  CMake Error at CMakeLists.txt:84 (add_subdirectory):
    The source directory

      /build/tmpa2fyk8aw/QtWebSockets

    does not contain a CMakeLists.txt file.
```
fixed

next bug: cmake is trying to run `sip-distinfo`

> ```/nix/store/bwlp4fdf5gldsq5iw48i419c1dp23yca-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_vendor/pep517/in_process/sip-distinfo```
which does not exist ... fixed

next bug:
```
Executing pipInstallPhase
/build/PyQt6-6.3.1/dist /build/PyQt6-6.3.1
Processing ./PyQt6-6.3.1-cp37-abi3-manylinux1_x86_64.whl
ERROR: Could not find a version that satisfies the requirement PyQt6-sip<14,>=13.4 (from pyqt6) (from versions: none)
ERROR: No matching distribution found for PyQt6-sip<14,>=13.4
```
&rarr; update pyqt-sip

next bug: `internal compiler error: Segmentation fault` ...
this looks like overloading (more jobs than NIX_BUILD_CORES)
todo: analyze with nix-build-profiler https://github.com/NixOS/nixpkgs/pull/180894

latest version is in my [pyqt6-cmake-test](https://github.com/milahu/nixpkgs/tree/pyqt6-cmake-test) branch

edit:

> this looks like overloading (more jobs than NIX_BUILD_CORES)
> todo: analyze with nix-build-profiler https://github.com/NixOS/nixpkgs/pull/180894

no. cpu load is exactly at NIX_BUILD_CORES

&rarr; update pyqt6-builder &rarr; no

&rarr; call `sip-build` directly

new bug: qmlimportscanner throws Segmentation fault
&rarr; configurePhase for qml fails, qml is not built, pyqt build fails on import check
```sh
#!/bin/sh

a=()
a+=(/nix/store/hmkhn0n62jwmzkq03f6x4s8ji3dxgi4i-qtdeclarative-6.3.1-dev/libexec/qmlimportscanner)
a+=(-rootPath)
a+=(/nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml)
a+=(-cmake-output)
a+=(-output-file)
a+=(/nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml/.qt_plugins/Qt6_QmlPlugins_Imports_QtQml.cmake)
a+=(/nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml/QtQml)
a+=(/nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml)
a+=(-qrcFiles)
a+=(/nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml/.rcc/qmake_QtQml.qrc)

set -x

exec "${a[@]}"
```
```
/nix/store/dqlwdqky1nca71nldpnjzc2qf55n01a9-qtdeclarative-6.3.1-dev/libexec/qmlimportscanner  -rootPath /nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml -cmake-output -output-file /nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml/.qt_plugins/Qt6_QmlPlugins_Imports_QtQml.cmake /nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml/QtQml /nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml -qrcFiles /nix/store/2dppmcpir5x8zjwwd4kl9awawb6k05gw-python3.10-PyQt6-6.3.1/dist/cfgtest_QtQml/.rcc/qmake_QtQml.qrc
Segmentation fault (core dumped)
```
&rarr; upstream issue [QTBUG-104928](https://bugreports.qt.io/browse/QTBUG-104928)
