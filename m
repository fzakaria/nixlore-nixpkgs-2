From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Wed, 30 Dec 2020 04:13:06 +0000
Message-ID: <106550.c752321382@nixpkgs.nixlore.dev>
In-Reply-To: <106550@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#issuecomment-752321382
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -c: Q_PID is undefined

I was able to get past this error by specifying the appropriate platform tag: https://github.com/ento/nixpkgs/commit/e9969b9e386835ae7d3f992fcfa177db773804e9 (only tested the `WS_X11` case locally)

Q_PID is typedef'd based on the active platform tag (note: the linked repo is a mirror):
https://github.com/baoboa/pyqt5/blob/25bdb92c38d9c0a915c6366769cc00a63a1f04b2/sip/QtCore/qprocess.sip#L23-L32

I'm not sure how Calibre's build system is bypassing/specifying this. (Nor am I entirely sure if this is the right approach. Specifying the platform tag _was_ the suggested fix [15 years ago](https://pyqt.riverbankcomputing.narkive.com/sdsCiE4Y/q-pid-undefined).)

----

Another fix before nix-build succeeded: add zeroconf to dependencies: https://github.com/ento/nixpkgs/commit/783b0ff3aee557ef8b64764f9c4391a4cda550e0

This was to address "No module named 'zeroconf'"
```
Installing binary: /nix/store/v4y8lz7k9qx8swqwk84d3ga0xn4cxcgr-calibre-5.6.0/bin/ebook-edit
Installing calibre environment module: /nix/store/v4y8lz7k9qx8swqwk84d3ga0xn4cxcgr-calibre-5.6.0/lib/python3.8/site-packages/init_calibre.py
Traceback (most recent call last):
  File "setup.py", line 119, in <module>
    sys.exit(main())
  File "setup.py", line 104, in main
    command.run_all(opts)
  File "/tmp/nix-build-calibre-5.6.0.drv-0/calibre-5.6.0/setup/__init__.py", line 203, in run_all
    self.run_cmd(self, opts)
  File "/tmp/nix-build-calibre-5.6.0.drv-0/calibre-5.6.0/setup/__init__.py", line 199, in run_cmd
    cmd.run(opts)
  File "/tmp/nix-build-calibre-5.6.0.drv-0/calibre-5.6.0/setup/install.py", line 150, in run
    self.run_postinstall()
  File "/tmp/nix-build-calibre-5.6.0.drv-0/calibre-5.6.0/setup/install.py", line 173, in run_postinstall
    from calibre.linux import PostInstall
  File "/tmp/nix-build-calibre-5.6.0.drv-0/calibre-5.6.0/src/calibre/linux.py", line 13, in <module>
    from calibre.customize.ui import all_input_formats
  File "/tmp/nix-build-calibre-5.6.0.drv-0/calibre-5.6.0/src/calibre/customize/ui.py", line 18, in <module>
    from calibre.customize.builtins import plugins as builtin_plugins
  File "/tmp/nix-build-calibre-5.6.0.drv-0/calibre-5.6.0/src/calibre/customize/builtins.py", line 748, in <module>
    from calibre.devices.smart_device_app.driver import SMART_DEVICE_APP
  File "/tmp/nix-build-calibre-5.6.0.drv-0/calibre-5.6.0/src/calibre/devices/smart_device_app/driver.py", line 2044, in <module>
    from zeroconf import (BadTypeInNameException, _HAS_A_TO_Z,
ModuleNotFoundError: No module named 'zeroconf'
builder for '/nix/store/1j58awdflb3nkdjs91fp9x11n0s02b0s-calibre-5.6.0.drv' failed with exit code 1
```
---

Another fix before I was able to launch calibre: update PyQt5 to use sip5: https://github.com/ento/nixpkgs/commit/5d60a5c9ada35a820bd8f8cf165d68df587dec3a

This was to address "RuntimeError: the sip module implements API v12.0 to v12.7 but the progress_indicator module requires API v12.8"
```
$ result/bin/calibre
Traceback (most recent call last):
  File "/nix/store/xdqpn3wbz9c01fbpz70q1gr8khww7hhd-calibre-5.6.0/bin/.calibre-wrapped", line 21, in <module>
    sys.exit(calibre())
  File "/nix/store/xdqpn3wbz9c01fbpz70q1gr8khww7hhd-calibre-5.6.0/lib/calibre/calibre/gui_launch.py", line 73, in calibre
    main(args)
  File "/nix/store/xdqpn3wbz9c01fbpz70q1gr8khww7hhd-calibre-5.6.0/lib/calibre/calibre/gui2/main.py", line 510, in main
    app, opts, args = init_qt(args)
  File "/nix/store/xdqpn3wbz9c01fbpz70q1gr8khww7hhd-calibre-5.6.0/lib/calibre/calibre/gui2/main.py", line 123, in init_qt
    app = Application(args, override_program_name=override, windows_app_uid=MAIN_APP_UID)
  File "/nix/store/xdqpn3wbz9c01fbpz70q1gr8khww7hhd-calibre-5.6.0/lib/calibre/calibre/gui2/__init__.py", line 886, in __init__
    from calibre_extensions import progress_indicator
RuntimeError: the sip module implements API v12.0 to v12.7 but the progress_indicator module requires API v12.8
```
^That commit shouldn't be used as-is - there's already a [draft PR](https://github.com/NixOS/nixpkgs/pull/100129) that updates sip to 5.x and I think we should coordinate with @FRidh on how to do it (whether to add a new pythonPackages.sip5 package etc).
