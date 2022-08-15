From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt5: fix build for aarch64-darwin
Date: Mon, 15 Aug 2022 05:05:24 +0000
Message-ID: <186612.c1214621865@nixpkgs.nixlore.dev>
In-Reply-To: <186612@nixpkgs.nixlore.dev>
References: <186612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186612#issuecomment-1214621865
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to build and run a simple PyQt5 app on my aarch64-darwin machine running macOS 12.5.

I've tried to build `qt-gui-cpp` from [ROS2 nix overlay](https://github.com/lopsided98/nix-ros-overlay) and got following error:
```
$ nix-build . -A rosPackages.humble.qt-gui-cpp
...
sip: /nix/store/5h9nvrqbx1hfrps608s50a4psv7r3ph3-python3.10-PyQt5-5.15.7/lib/python3.10/site-packages/PyQt5/bindings/QtCore/QtCoremod.sip:23: syntax error
Traceback (most recent call last):
  File "/nix/store/zn02qf7bfycqyf6n2kay5xk659fvrwkd-ros-humble-python-qt-binding-1.1.1-r3/share/python_qt_binding/cmake/sip_configure.py", line 124, in <module>
    subprocess.check_call(cmd)
  File "/nix/store/v4iwl6az3wax9nw0wl42kjpq4vfdd7j4-python3-3.10.5/lib/python3.10/subprocess.py", line 369, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/gg4lw849qhm234fjgjbkmb53csl73jvf-python3.10-sip-4.19.25/bin/sip', '-c', '/tmp/nix-build-ros-humble-qt-gui-cpp-2.2.1-r2.drv-0/qt_gui_core-release-release-humble-qt_gui_cpp-2.2.1-2/build/sip/qt_gui_cpp_sip', '-b', '/tmp/nix-build-ros-humble-qt-gui-cpp-2.2.1-r2.drv-0/qt_gui_core-release-release-humble-qt_gui_cpp-2.2.1-2/build/sip/qt_gui_cpp_sip/pyqtscripting.sbf', '-I', '/nix/store/5h9nvrqbx1hfrps608s50a4psv7r3ph3-python3.10-PyQt5-5.15.7/lib/python3.10/site-packages/PyQt5/bindings', '-w', '-n', 'PyQt5.sip', '-t', 'Qt_5_15_0', '-t', 'WS_MACX', 'qt_gui_cpp.sip']' returned non-zero exit status 1.
make[2]: *** [src/qt_gui_cpp_sip/CMakeFiles/libqt_gui_cpp_sip.dir/build.make:103: sip/qt_gui_cpp_sip/Makefile] Error 1
make[1]: *** [CMakeFiles/Makefile2:253: src/qt_gui_cpp_sip/CMakeFiles/libqt_gui_cpp_sip.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```
But I hope that it is not nixpkgs issue - just some PyQt bug, will debug it later.

>  I've submitted an inquiry to their mailing list pointing out this issue so hopefully they fix it soon.

Can you show me this thread in ml? Cannot find it here: https://www.riverbankcomputing.com/pipermail/pyqt/2022-August/thread.html.

> Could you add a comment to that effect?

I don't know what to comment) Hope they will fix SIP quickly so we can remove hacks from nixpkgs.
