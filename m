From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plover.dev and plover.stable will not start. Error is: Xlib.error.DisplayConnectionError: Can't connect to display ":0": b'No protocol specified\n'
Date: Wed, 20 Oct 2021 20:12:35 +0000
Message-ID: <141797.c948000906@nixpkgs.nixlore.dev>
In-Reply-To: <141797@nixpkgs.nixlore.dev>
References: <141797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141797#issuecomment-948000906
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the plover I'm running is `python3.9-plover-4.0.0.dev10`, actually. Here are the contents of `which plover`:
```bash
#! /nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash -e
export PATH='/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin:/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/bin:/nix/store/6q53iqnb97lcxjfr8h9c7w0pvqyhgbdn-python3.9-Babel-2.9.1/bin:/nix/store/s3021pj3fwwr4zqb7qm4rjmpjdh3cc3d-qtdeclarative-5.15.2-bin/bin:/nix/store/qq35n3bxx8cyhw24hmf8694lrr57vahi-python3.9-PyQt5-5.15.4/bin:/nix/store/hdmaipax6qf9g3bsr4nh9x58mkwp4rh8-python3.9-pyserial-3.5/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
export QT_PLUGIN_PATH='/nix/store/w2p7rzhx5bwn4j7h96l9gbbm4nlcbj65-qtbase-5.15.2-bin/lib/qt-5.15.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/qvybkp3s09j49ybyd342jh7jqqnqiif0-qtsvg-5.15.2-bin/lib/qt-5.15.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/s3021pj3fwwr4zqb7qm4rjmpjdh3cc3d-qtdeclarative-5.15.2-bin/lib/qt-5.15.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/s3021pj3fwwr4zqb7qm4rjmpjdh3cc3d-qtdeclarative-5.15.2-bin/lib/qt-5.15.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/nj5mwrrybhnymcxg4f41p7h66sjxbgm6-qtquickcontrols-5.15.2/lib/qt-5.15.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/f8a5plhlc1j3x01ji64l790wjcgdblr7-qtwayland-5.15.2-bin/lib/qt-5.15.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/f8a5plhlc1j3x01ji64l790wjcgdblr7-qtwayland-5.15.2-bin/lib/qt-5.15.2/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
exec -a "$0" "/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/bin/.plover-wrapped"  "$@"
```
Is that qt-wrapped? Either way, it still doesn't work. Here's the error there (error posted above was probably from a `nix-env` installed version, but it's basically the same error as this one, from the `configuration.nix` installed version:
```
Unexpected error: Traceback (most recent call last):
  File "/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/lib/python3.9/site-packages/plover/scripts/main.py", line 131, in main
    code = gui.main(config, controller)
  File "/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/lib/python3.9/site-packages/plover/gui_qt/main.py", line 98, in main
    app = Application(config, controller, use_qt_notifications)
  File "/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/lib/python3.9/site-packages/plover/gui_qt/main.py", line 31, in __init__
    from plover.gui_qt.main_window import MainWindow
  File "/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/lib/python3.9/site-packages/plover/gui_qt/main_window.py", line 16, in <module>
    from plover.oslayer import wmctrl
  File "/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/lib/python3.9/site-packages/plover/oslayer/wmctrl.py", line 34, in <module>
    wmctrl = WmCtrl()
  File "/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/lib/python3.9/site-packages/plover/oslayer/xwmctrl.py", line 9, in __init__
    self._display = display.Display()
  File "/nix/store/240yih21agqh8cffi2i7i3xsvzb0s6lm-python3.9-xlib-0.29/lib/python3.9/site-packages/Xlib/display.py", line 89, in __init__
    self.display = _BaseDisplay(display)
  File "/nix/store/240yih21agqh8cffi2i7i3xsvzb0s6lm-python3.9-xlib-0.29/lib/python3.9/site-packages/Xlib/display.py", line 71, in __init__
    protocol_display.Display.__init__(self, *args, **keys)
  File "/nix/store/240yih21agqh8cffi2i7i3xsvzb0s6lm-python3.9-xlib-0.29/lib/python3.9/site-packages/Xlib/protocol/display.py", line 166, in __init__
    raise error.DisplayConnectionError(self.display_name, r.reason)
Xlib.error.DisplayConnectionError: Can't connect to display ":0": b'No protocol specified\n'

Exception ignored in: <function Application.__del__ at 0x7f51e9ea9280>
Traceback (most recent call last):
  File "/nix/store/0lvvkx4cwqjdk0ns7lp4qxrqbd4c3kya-python3.9-plover-4.0.0.dev10/lib/python3.9/site-packages/plover/gui_qt/main.py", line 71, in __del__
    del self._win
AttributeError: _win
```
