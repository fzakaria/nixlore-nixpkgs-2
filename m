From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Mon, 13 Jun 2022 14:53:36 +0000
Message-ID: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

continue #175510 by @nrdxp

**Description of changes**

add qt6 (#169296) bindings for python.
we already have pyside6 as qt6-for-python
but pyqt6 and pyside6 have different APIs, so we need both

fix some build tools, to build pyqt6 with cmake.
originally, pyqt6 is built with qmake, but that is broken in qt6 (cannot find qt modules)
fixing qmake is less useful, as since qt6, qmake is deprecated in favor of cmake

**upstream issues**

* qmake2cmake
  * [QTBUG-104194](https://bugreports.qt.io/browse/QTBUG-104194) to implement target install commands
  * [QTBUG-104195](https://bugreports.qt.io/browse/QTBUG-104195) to fix parsing of literal strings. simple workaround: wrap string in quotes
* sip
  * [support absolute filepath in name argument](https://www.riverbankcomputing.com/pipermail/pyqt/2022-June/044700.html)

some patches are not required, but useful for debugging,
for example to dump the generated cmake files to stdout

Configure summary
these are the default settings. i have not tried to build all modules
```
---- Configure summary ----

These bindings will be built:

  [x] QtCore
  [x] QtNetwork
  [x] QtGui
  [x] QtQml
  [x] QtWidgets
  [x] QtDBus
  [ ] QtDesigner
  [ ] QtHelp
  [x] QtOpenGL
  [x] QtOpenGLWidgets
  [x] QtPrintSupport
  [x] QtQuick
  [ ] QtQuick3D
  [x] QtQuickWidgets
  [x] QtSql
  [x] QtSvg
  [x] QtSvgWidgets
  [x] QtTest
  [x] QtXml
  [ ] QtMultimedia
  [ ] QtMultimediaWidgets
  [ ] QtPositioning
  [ ] QtRemoteObjects
  [ ] QtSensors
  [ ] QtSerialPort
  [x] QtWebChannel
  [x] QtWebSockets
  [ ] QtBluetooth
  [ ] QtNfc
  [ ] QAxContainer
```
pyqt6-hello-world.py
```py
import sys

#from PyQt6.QtCore import *
#from PyQt6.QtGui import *
from PyQt6.QtWidgets import *

app = QApplication(sys.argv)

w = QWidget()
b = QLabel(w)
b.setText("hello")
w.setGeometry(100, 100, 200, 50)
b.move(50, 20)
w.setWindowTitle("pyqt")
w.show()

sys.exit(app.exec())

#app.exec(); del app
```
fixed: runtime error: Cannot add multiple registrations for QtQml
the qtdeclarative bindings fail in checkPhase / on runtime
```sh
$ python3 -c "import PyQt6.QtQml"
Cannot add multiple registrations for QtQml
Aborted (core dumped)
```
[qtdeclarative/src/qml/qml/qqmlmetatype.cpp](https://code.qt.io/cgit/qt/qtdeclarative.git/tree/src/qml/qml/qqmlmetatype.cpp?h=dev#n272)
```cc
void QQmlMetaType::qmlInsertModuleRegistration(const QString &uri, void (*registerFunction)())
{
    QQmlMetaTypeDataPtr data;
    if (data->moduleTypeRegistrationFunctions.contains(uri))
        qFatal("Cannot add multiple registrations for %s", qPrintable(uri));
    else
        data->moduleTypeRegistrationFunctions.insert(uri, registerFunction);
}
```
im clueless for now. hope to fix this soon
first guess: this needs proper qt env with qml import paths

gdb backtrace
```
$ gdb python3

(gdb) run ./result/bin/.pyqt6-test.py-wrapped
Starting program: /nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin/python3.9 ./result/bin/.pyqt6-test.py-wrapped
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/fz33c1mfi2krpg1lwzizfw28kj705yg0-glibc-2.34-210/lib/libthread_db.so.1".
trying to import PyQt6.QtQml
warning: File "/nix/store/g9x3cm8wdmpm86pyiff6arx8skmdwkn7-gcc-11.3.0-lib/lib/libstdc++.so.6.0.29-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/8dn12i3d7harw8g7dzk6dy7c5diz5ibp-gcc-11.3.0-lib".
Cannot add multiple registrations for QtQml

Program received signal SIGABRT, Aborted.
0x00007ffff7934c1f in __pthread_kill_implementation () from /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6

(gdb) bt
#0  0x00007ffff7934c1f in __pthread_kill_implementation () from /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6
#1  0x00007ffff78ea042 in raise () from /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6
#2  0x00007ffff78d549c in abort () from /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6
#3  0x00007fffe8878520 in qAbort() () from /nix/store/mpxx1jy7bwvg4vd98h4p2h2d3zvq4blx-qtbase-6.3.0/lib/libQt6Core.so.6
#4  0x00007fffe8878c70 in QMessageLogger::fatal(char const*, ...) const () from /nix/store/mpxx1jy7bwvg4vd98h4p2h2d3zvq4blx-qtbase-6.3.0/lib/libQt6Core.so.6

// Cannot add multiple registrations for QtQml

#5  0x00007fffe905f8ae in QQmlMetaType::qmlInsertModuleRegistration(QString const&, void (*)()) [clone .cold] ()
   from /nix/store/s6z72847bbdf6xgacb17455j44xrnkl3-qtdeclarative-6.3.0/lib/libQt6Qml.so.6

#6  0x00007fffe9e310de in _GLOBAL__sub_I_qtqml_qmltyperegistrations.cpp ()
   from /nix/store/p4sazzaa430i7lxklb0ghnx8syxrz25c-python3.9-PyQt6-6.3.0/lib/python3.9/site-packages/PyQt6/QtQml.abi3.so

#7  0x00007ffff7fcef8e in call_init () from /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/ld-linux-x86-64.so.2
```
&rarr; maybe a bug in `_GLOBAL__sub_I_qtqml_qmltyperegistrations.cpp`

this cmake output looks suspicious
especially `Automatic QML type registration for target QtQml`
produced by [qtdeclarative/src/qml/Qt6QmlMacros.cmake](https://code.qt.io/cgit/qt/qtdeclarative.git/tree/src/qml/Qt6QmlMacros.cmake#n2362)
```
[ 14%] Running moc --collect-json for target QtQml
[ 14%] Running rcc for resource qmake_QtQml
[ 14%] Automatic QML type registration for target QtQml
Consolidate compiler generated dependencies of target QtQml
[ 15%] Building CXX object QtQml/CMakeFiles/QtQml.dir/QtQml_autogen/mocs_compilation.cpp.o
```
&rarr; disable cmake's qml type generator
```cmake
qt_add_qml_module(
    URI "..."
    VERSION "..."
    NO_GENERATE_QMLTYPES
)
```
fixed : )

now
```py
#!/usr/bin/env python3
print("trying to import PyQt6.QtQml")
import PyQt6.QtQml
print("PyQt6.QtQml", PyQt6.QtQml)
```
prints
```
trying to import PyQt6.QtQml
PyQt6.QtQml <module 'PyQt6.QtQml' from '/nix/store/05q4krlqix8388ddz0sifd81hb51008m-python3.9-PyQt6-6.3.0/lib/python3.9/site-packages/PyQt6/QtQml.abi3.so'>
```
**TODO**

sync with #178171 (qt 6.3.1)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177530
base-commit: 89b876316c0d1e81085dda5db120a7fb535b7e95
