From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD does not compile on 20.09, seems to be related with pyside2
Date: Sun, 27 Sep 2020 16:17:39 +0000
Message-ID: <98955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98955
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
When adding freeCAD in `environment.systemPackages`, `nixos-rebuild boot` fails.

**To Reproduce**
Steps to reproduce the behavior:
1. set configure.nix as
```
environment.systemPackages = with pkgs; [
...
freecad
...
]
```
2. run `nixos-rebuild boot`
3. it failed

**Expected behavior**
A clear and concise description of what you expected to happen.
`nixos-rebuild boot` should succeed

**Screenshots**
If applicable, add screenshots to help explain your problem.
The relevant lines of `nixos-rebuild boot` are:
```
FAILED: src/Gui/CMakeFiles/FreeCADGui.dir/WidgetFactory.cpp.o
/nix/store/8pbwywcj6vbswz7xmy2dh716x8blgh8w-gcc-wrapper-9.3.0/bin/g++ -DBUILD_ADDONMGR -DCMAKE_BUILD_TYPE=\"Release\" -DFreeCADGui_EXPORTS -DHAVE_CONFIG_H -DHAVE_PYSIDE2 -DHAVE_SHIBOKEN2 -DNDEBUG -DOCC_CONVERT_SIGNALS -DPYSIDE_QML_SUPPORT=1 -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_PRINTSUPPORT_LIB -DQT_SVG_LIB -DQT_UITOOLS_LIB -DQT_WIDGETS_LIB -DQT_XML_LIB -D_OCC64 -I. -Isrc -I../src -I../src/Gui -I../src/Gui/Quarter -Isrc/Gui -I../src/Gui/.. -Isrc/Gui/.. -Isrc/Gui/Language -Isrc/Gui/propertyeditor -Isrc/Gui/TaskView -Isrc/Gui/Quarter -Isrc/Gui/DAGView -I/nix/store/nzymah5fqp8kyc86hmyc0b9w9vm03g0a-eigen-3.3.7/include/eigen3 -I/nix/store/lr481c7y9llvf3413567k26qrh05f8g8-pyside2-5.15.0/include/PySide2/QtCore -I/nix/store/lr481c7y9llvf3413567k26qrh05f8g8-pyside2-5.15.0/include/PySide2/QtWidgets -I/nix/store/lr481c7y9llvf3413567k26qrh05f8g8-pyside2-5.15.0/include/PySide2/QtGui -I/nix/store/lr481c7y9llvf3413567k26qrh05f8g8-pyside2-5.15.0/include/PySide2/QtGui/QtCore -I/nix/store/lr481c7y9llvf3413567k26qrh05f8g8-pyside2-5.15.0/include/PySide2/QtGui/QtGui -I/nix/store/lr481c7y9llvf3413567k26qrh05f8g8-pyside2-5.15.0/include/PySide2/QtGui/QtWidgets -isystem /nix/store/cpzs1hpwzs23c41haa4dap0zjfx6xych-python3-3.7.9/include/python3.7m -isystem /nix/store/pal1h7r5l5qi5f01sxs2i5ph9i0xxzb1-qtbase-5.14.2-dev/include/QtCore -isystem /nix/store/pal1h7r5l5qi5f01sxs2i5ph9i0xxzb1-qtbase-5.14.2-dev/./mkspecs/linux-g++ -isystem /nix/store/pal1h7r5l5qi5f01sxs2i5ph9i0xxzb1-qtbase-5.14.2-dev/include/QtWidgets -isystem /nix/store/pal1h7r5l5qi5f01sxs2i5ph9i0xxzb1-qtbase-5.14.2-dev/include/QtGui -isystem /nix/store/pal1h7r5l5qi5f01sxs2i5ph9i0xxzb1-qtbase-5.14.2-dev/include/QtOpenGL -isystem /nix/store/pal1h7r5l5qi5f01sxs2i5ph9i0xxzb1-qtbase-5.14.2-dev/include/QtPrintSupport -isystem /nix/store/qj7lc6kfzp5i5r6cvyx1jkfqqqvyb223-qtsvg-5.14.2-dev/include/QtSvg -isystem /nix/store/pal1h7r5l5qi5f01sxs2i5ph9i0xxzb1-qtbase-5.14.2-dev/include/QtNetwork -isystem /nix/store/7yyhny70s1gpx3j7vxbaa74lr4ch9fbh-qttools-5.14.2-dev/include/QtUiTools -isystem /nix/store/pal1h7r5l5qi5f01sxs2i5ph9i0xxzb1-qtbase-5.14.2-dev/include/QtXml -isystem /nix/store/nx3fqb3zn1qmrifk39z67x1xg2hm5ljj-shiboken2-5.15.0/include/shiboken2 -isystem /nix/store/lr481c7y9llvf3413567k26qrh05f8g8-pyside2-5.15.0/include/PySide2 -Wall -Wextra -Wno-write-strings  -std=c++11 -D_OCC64 -O3 -DNDEBUG -fPIC -pthread -I/nix/store/cfw0zgan9q419ws0l77wllscc27q4c19-openmpi-4.0.5/include -fPIC -MD -MT src/Gui/CMakeFiles/FreeCADGui.dir/WidgetFactory.cpp.o -MF src/Gui/CMakeFiles/FreeCADGui.dir/WidgetFactory.cpp.o.d -o src/Gui/CMakeFiles/FreeCADGui.dir/WidgetFactory.cpp.o -c ../src/Gui/WidgetFactory.cpp
In file included from ../src/Gui/WidgetFactory.cpp:85:
/nix/store/lr481c7y9llvf3413567k26qrh05f8g8-pyside2-5.15.0/include/PySide2/QtCore/pyside2_qtcore_python.h:107:10: fatal error: qcborstreamreader.h: No such file or directory
  107 | #include <qcborstreamreader.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
<some probably unrelavent lines>
ninja: build stopped: subcommand failed.
builder for '/nix/store/vci031rbbapcc0mickj7n3mn67psg709-freecad-0.18.4.drv' failed with exit code 1
cannot build derivation '/nix/store/b9822z62g31lywgsi2hfxyppq0pbb2ni-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rchafk6zbbpyas07kalszvrrilmbjgra-nixos-system-perseus-20.09beta482.b0a587f2efc.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rchafk6zbbpyas07kalszvrrilmbjgra-nixos-system-perseus-20.09beta482.b0a587f2efc.drv' failed
```
**Additional context**
Add any other context about the problem here.
I'm using the latest kernel as
```
boot.kernelPackages = pkgs.linuxPackages_latest;
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.11, NixOS, 20.09beta482.b0a587f2efc (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09"`
 - channels(astrojhgu): `""`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/98955
