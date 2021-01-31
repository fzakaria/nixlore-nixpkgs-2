From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PySide2 cannot use material style, import URI contains nix store path
Date: Sun, 31 Jan 2021 22:19:22 +0000
Message-ID: <111501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111501
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The PySide2 python module fails to load its material style.

**To Reproduce**
1.  Get in a nix shell with PySide2: `nix-shell -p "[qt5.full (python3.withPackages (ps: [ps.pyside2]))]"`
2. Use main.py and view.qml from the [example](https://doc.qt.io/qtforpython/tutorials/qmlintegration/qmlintegration.html) for QML/Python integration, replace "PySide6" with "PySide2" in that file and delete line `from style_rc import *`, or use this patch:
    ~~~
    @@ -41,11 +41,10 @@
     import sys
     from os.path import abspath, dirname, join

    -from PySide6.QtCore import QObject, Slot
    -from PySide6.QtGui import QGuiApplication
    -from PySide6.QtQml import QQmlApplicationEngine
    +from PySide2.QtCore import QObject, Slot
    +from PySide2.QtGui import QGuiApplication
    +from PySide2.QtQml import QQmlApplicationEngine

    -from style_rc import *

     class Bridge(QObject):
    ~~~
3. Verify demo application runs with "default" style: `python main.py`
4. Run `python main.py --style material`

Result:

~~~
QQmlApplicationEngine failed to load component
file:///tmp/qml/view.qml:48:1: Type ApplicationWindow unavailable
file:///nix/store/9gd5qydzgvn8y6sd1g1z824aafzk9agf-qtquickcontrols2-5.15.2-bin/lib/qt-5.15.2/qml/QtQuick/Controls.2/Material/qmldir: plugin cannot be loaded for module ".nix.store.9gd5qydzgvn8y6sd1g1z824aafzk9agf-qtquickcontrols2-5.15.2-bin.lib.qt-5.15.2.qml.QtQuick.Controls.Material": Module namespace 'QtQuick.Controls.Material' does not match import URI '.nix.store.9gd5qydzgvn8y6sd1g1z824aafzk9agf-qtquickcontrols2-5.15.2-bin.lib.qt-5.15.2.qml.QtQuick.Controls.Material'
~~~

Looks like it is using the `/nix/store/<hash>-<name>/bin/lib/qt-5.15.2/qml` part of the path as import URI when it shouldn't, no idea how to change that however.

**Expected behavior**
The demo application launches with material style.

**Notify maintainers**
@gebner

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2555.41dddb12837 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(musteresel): `"nixos-new-21.03pre266259.2fcf614ea38"`
 - channels(root): `"nixos-20.09.2555.41dddb12837"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111501
