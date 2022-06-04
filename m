From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Sat, 04 Jun 2022 21:58:57 +0000
Message-ID: <175510.c1146691713@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1146691713
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you could try porting [pyqtbuild](https://www.riverbankcomputing.com/hg/PyQt-builder/file/tip/pyqtbuild/builder.py) to cmake

[i gave it a try](https://github.com/NixOS/nixpkgs/commit/a19e174e88edd5ae2359e90cdcd3470f14f1cc6d). im stuck at
`AttributeError: module 'sipbuild.api' has no attribute 'prepare_metadata_for_build_wheel'`
and
`Exception: No .dist-info folder found in wheel`
```
  [ 93%] Built target QtWebChannel
  [ 95%] Automatic MOC and UIC for target QtWebSockets
  [ 95%] Built target QtWebSockets_autogen
  Consolidate compiler generated dependencies of target QtWebSockets
  [100%] Built target QtWebSockets
  Install the project...
  -- Install configuration: ""
  -- Installing: /build/tmp82gabk4e/lib64/libQtNetwork.so
  -- Set runtime path of "/build/tmp82gabk4e/lib64/libQtNetwork.so" to "$ORIGIN:$ORIGIN/../lib64"

[...]

  -- Installing: /build/tmp82gabk4e/lib64/libQtWebChannel.so
  -- Set runtime path of "/build/tmp82gabk4e/lib64/libQtWebChannel.so" to "$ORIGIN:$ORIGIN/../lib64"
  -- Installing: /build/tmp82gabk4e/lib64/libQtWebSockets.so
  -- Set runtime path of "/build/tmp82gabk4e/lib64/libQtWebSockets.so" to "$ORIGIN:$ORIGIN/../lib64"
  Traceback (most recent call last):
    File "/nix/store/d5ll8w6x4b75rid43s6hfwf7hlxcsqbk-python3.9-pip-22.0.4/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.p>
      hook = backend.prepare_metadata_for_build_wheel
  AttributeError: module 'sipbuild.api' has no attribute 'prepare_metadata_for_build_wheel'

  During handling of the above exception, another exception occurred:

  Traceback (most recent call last):
    File "/nix/store/d5ll8w6x4b75rid43s6hfwf7hlxcsqbk-python3.9-pip-22.0.4/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.p>
      main()
    File "/nix/store/d5ll8w6x4b75rid43s6hfwf7hlxcsqbk-python3.9-pip-22.0.4/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.p>
      json_out['return_val'] = hook(**hook_input['kwargs'])
    File "/nix/store/d5ll8w6x4b75rid43s6hfwf7hlxcsqbk-python3.9-pip-22.0.4/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.p>
      return _get_wheel_metadata_from_wheel(whl_basename, metadata_directory,
    File "/nix/store/d5ll8w6x4b75rid43s6hfwf7hlxcsqbk-python3.9-pip-22.0.4/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.p>
      dist_info = _dist_info_files(zipf)
    File "/nix/store/d5ll8w6x4b75rid43s6hfwf7hlxcsqbk-python3.9-pip-22.0.4/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.p>
      raise Exception("No .dist-info folder found in wheel")
  Exception: No .dist-info folder found in wheel
  error: subprocess-exited-with-error
```
edit: ~~probably because dbus was not found~~. but your `sip-build` solution looks better : )

edit: qmake2cmake fails to convert PyQt6.pro, so the `distinfo` target is missing
```qmake
# PyQt6.pro

# this part is converted

TEMPLATE = subdirs
CONFIG += ordered nostrip
SUBDIRS = dbus QtNetwork QtGui QtWidgets QtDBus QtOpenGL QtOpenGLWidgets QtPrintSupport QtQuick QtQuickWidgets QtSql QtSvg QtSvgWidgets QtTest Q>

# this part is not converted

lupdate.path = /build/tmpo87qk8qu/wheel/PyQt6
lupdate.files = /build/PyQt6-6.3.0/lupdate
INSTALLS += lupdate

uic.path = /build/tmpo87qk8qu/wheel/PyQt6
uic.files = /build/PyQt6-6.3.0/uic
INSTALLS += uic

init.path = /build/tmpo87qk8qu/wheel/PyQt6
init.files = /build/tmpo87qk8qu/__init__.py
INSTALLS += init

distinfo.depends = install_subtargets install_lupdate install_uic install_init
distinfo.extra = sip-distinfo --inventory /build/tmpo87qk8qu/inventory.txt --project-root /build/PyQt6-6.3.0 --prefix \"$(INSTALL_ROOT)\" --generator _in_process.py --wheel-tag cp37-abi3-manylinux1_x86_64 --console-script pylupdate6=PyQt6.lupdate.pylupdate:main --console-script pyuic6=PyQt6.uic.pyuic:main --requires-dist \"PyQt6-sip (>=13.2, <14)\" /build/tmpo87qk8qu/wheel/PyQt6-6.3.0.dist-info
distinfo.path = /build/tmpo87qk8qu/wheel
INSTALLS += distinfo
```
