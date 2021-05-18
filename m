From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: 0.0.16 -> 0.0.17
Date: Tue, 18 May 2021 20:29:23 +0000
Message-ID: <123257.c843536748@nixpkgs.nixlore.dev>
In-Reply-To: <123257@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257#issuecomment-843536748
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so know most tests are working, but a few still fail :
```
FAILED test/test_images.py::test_get_cairo_surface[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_images.py::TestImg::test_init[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_images.py::TestImg::test_from_path[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_images.py::TestImg::test_pattern[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_images.py::TestImg::test_pattern_rotate[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_manager.py::test_default_float[xephyr0-ManagerConfig] - Asse...
FAILED test/test_manager.py::test_user_position[ManagerConfig] - AssertionErr...
FAILED test/test_manager.py::test_only_one_focus[ManagerConfig] - AssertionEr...
FAILED test/test_manager.py::test_only_wm_protocols_focus[ManagerConfig] - As...
FAILED test/test_manager.py::test_only_input_hint_focus[ManagerConfig] - Asse...
FAILED test/test_manager.py::test_no_focus[ManagerConfig] - AssertionError: W...
FAILED test/test_manager.py::test_hints_setting_unsetting[ManagerConfig] - As...
FAILED test/test_manager.py::test_strut_handling[ManagerConfig] - AssertionEr...
FAILED test/test_qtile_cmd.py::test_qtile_cmd[ServerConfig] - FileNotFoundErr...
FAILED test/test_window.py::test_min_size_hint[BareConfig] - AssertionError: ...
FAILED test/test_window.py::test_min_size_hint_no_flag[BareConfig] - Assertio...
FAILED test/test_window.py::test_max_size_hint[BareConfig] - AssertionError: ...
FAILED test/test_window.py::test_max_size_hint_no_flag[BareConfig] - Assertio...
FAILED test/test_window.py::test_both_size_hints[BareConfig] - AssertionError...
FAILED test/widgets/test_battery.py::test_images_good - cairocffi.pixbuf.Imag...
FAILED test/widgets/test_volume.py::test_images_good - cairocffi.pixbuf.Image...
======= 21 failed, 415 passed, 7 skipped, 1 warning in 439.52s (0:07:19) =======
builder for '/nix/store/pxbz2h39rlszis9n9sqs20wkmppvkapz-qtile-0.17.0.drv' failed with exit code 1
error: build of '/nix/store/pxbz2h39rlszis9n9sqs20wkmppvkapz-qtile-0.17.0.drv' failed
```
Full logs :
```
warning: unknown setting 'experimental-features'
these derivations will be built:
  /nix/store/pxbz2h39rlszis9n9sqs20wkmppvkapz-qtile-0.17.0.drv
building '/nix/store/pxbz2h39rlszis9n9sqs20wkmppvkapz-qtile-0.17.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
unpacking sources
unpacking source archive /nix/store/9g95z0047bf6g6hc7pi8d5zqyqhmqbdn-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
patching sources
applying patch /nix/store/n3a7p3ykjncp6x5l4gqh2qgsacvyzn4z-0001-Substitution-vars-for-absolute-paths.patch
patching file libqtile/backend/x11/xcursors.py
Hunk #1 succeeded at 107 with fuzz 2.
patching file libqtile/pangocffi.py
applying patch /nix/store/45marjhn0knscmqrgh4iz7kgzwjzd2i2-0002-Restore-PATH-and-PYTHONPATH.patch
patching file libqtile/scripts/run_cmd.py
patching file libqtile/scripts/shell.py
patching file libqtile/scripts/top.py
patching file libqtile/utils.py
applying patch /nix/store/jpppni4xk22c1s4rg0sbm2lrbv6pd9j6-0003-Restart-executable.patch
patching file libqtile/core/lifecycle.py
patching file libqtile/interactive/iqshell_install.py
applying patch /nix/store/jcgjk4y16fdk8rvndkmb8mwv7i34jmwd-good.patch
patching file scripts/xephyr
patching file test/conftest.py
patching script interpreter paths in ./scripts/xephyr
./scripts/xephyr: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/bash"
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
building pango
building xcursors
building pulseaudio volume control
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-3.8
creating build/lib.linux-x86_64-3.8/libqtile
copying libqtile/__init__.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/_ffi_pango.py -> build/lib.linux-x86_64-3.8/libqtile
creating build/lib.linux-x86_64-3.8/libqtile/backend
creating build/lib.linux-x86_64-3.8/libqtile/backend/x11
copying libqtile/backend/x11/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/backend/x11
copying libqtile/backend/x11/_ffi_xcursors.py -> build/lib.linux-x86_64-3.8/libqtile/backend/x11
copying libqtile/utils.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/pangocffi.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/drawer.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/dgroups.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/confreader.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/configurable.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/config.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/command_object.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/command_interface.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/command_graph.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/command_client.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/bar.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/xkeysyms.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/window.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/sh.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/scratchpad.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/popup.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/pango_ffi_build.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/notify.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/log_utils.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/lazy.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/ipc.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/images.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/hook.py -> build/lib.linux-x86_64-3.8/libqtile
copying libqtile/group.py -> build/lib.linux-x86_64-3.8/libqtile
creating build/lib.linux-x86_64-3.8/libqtile/core
copying libqtile/core/lifecycle.py -> build/lib.linux-x86_64-3.8/libqtile/core
copying libqtile/core/state.py -> build/lib.linux-x86_64-3.8/libqtile/core
copying libqtile/core/manager.py -> build/lib.linux-x86_64-3.8/libqtile/core
copying libqtile/core/loop.py -> build/lib.linux-x86_64-3.8/libqtile/core
copying libqtile/core/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/core
creating build/lib.linux-x86_64-3.8/libqtile/command
copying libqtile/command/interface.py -> build/lib.linux-x86_64-3.8/libqtile/command
copying libqtile/command/graph.py -> build/lib.linux-x86_64-3.8/libqtile/command
copying libqtile/command/client.py -> build/lib.linux-x86_64-3.8/libqtile/command
copying libqtile/command/base.py -> build/lib.linux-x86_64-3.8/libqtile/command
copying libqtile/command/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/command
copying libqtile/backend/base.py -> build/lib.linux-x86_64-3.8/libqtile/backend
copying libqtile/backend/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/backend
creating build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/widgetbox.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/wallpaper.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/volume.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/textbox.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/tasklist.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/systray.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/stock_ticker.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/spacer.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/she.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/sep.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/sensors.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/quick_exit.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/pulseaudio_ffi.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/pulse_volume.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/prompt.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/pomodoro.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/open_weather.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/notify.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/net.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/mpris2widget.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/wlan.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/windowtabs.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/windowname.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/window_count.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/mpd2widget.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/moc.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/memory.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/maildir.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/launchbar.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/khal_calendar.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/keyboardlayout.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/keyboardkbdd.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/import_error.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/imapwidget.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/image.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/idlerpg.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/groupbox.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/graph.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/gmail_checker.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/generic_poll_text.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/df.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/debuginfo.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/currentscreen.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/currentlayout.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/crashme.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/cpu.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/countdown.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/cmus.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/clock.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/clipboard.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/chord.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/check_updates.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/caps_num_lock_indicator.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/canto.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/bitcoin_ticker.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/battery.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/base.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/backlight.py -> build/lib.linux-x86_64-3.8/libqtile/widget
copying libqtile/widget/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/widget
creating build/lib.linux-x86_64-3.8/libqtile/scripts
copying libqtile/scripts/top.py -> build/lib.linux-x86_64-3.8/libqtile/scripts
copying libqtile/scripts/shell.py -> build/lib.linux-x86_64-3.8/libqtile/scripts
copying libqtile/scripts/run_cmd.py -> build/lib.linux-x86_64-3.8/libqtile/scripts
copying libqtile/scripts/start.py -> build/lib.linux-x86_64-3.8/libqtile/scripts
copying libqtile/scripts/main.py -> build/lib.linux-x86_64-3.8/libqtile/scripts
copying libqtile/scripts/cmd_obj.py -> build/lib.linux-x86_64-3.8/libqtile/scripts
copying libqtile/scripts/check.py -> build/lib.linux-x86_64-3.8/libqtile/scripts
copying libqtile/scripts/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/scripts
creating build/lib.linux-x86_64-3.8/libqtile/resources
copying libqtile/resources/default_config.py -> build/lib.linux-x86_64-3.8/libqtile/resources
copying libqtile/resources/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/resources
creating build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/zoomy.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/xmonad.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/verticaltile.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/tree.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/tile.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/stack.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/slice.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/ratiotile.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/max.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/matrix.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/floating.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/columns.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/bsp.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/base.py -> build/lib.linux-x86_64-3.8/libqtile/layout
copying libqtile/layout/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/layout
creating build/lib.linux-x86_64-3.8/libqtile/interactive
copying libqtile/interactive/iqshell_install.py -> build/lib.linux-x86_64-3.8/libqtile/interactive
copying libqtile/interactive/iqshell_kernel.py -> build/lib.linux-x86_64-3.8/libqtile/interactive
copying libqtile/interactive/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/interactive
creating build/lib.linux-x86_64-3.8/libqtile/extension
copying libqtile/extension/window_list.py -> build/lib.linux-x86_64-3.8/libqtile/extension
copying libqtile/extension/dmenu.py -> build/lib.linux-x86_64-3.8/libqtile/extension
copying libqtile/extension/command_set.py -> build/lib.linux-x86_64-3.8/libqtile/extension
copying libqtile/extension/base.py -> build/lib.linux-x86_64-3.8/libqtile/extension
copying libqtile/extension/__init__.py -> build/lib.linux-x86_64-3.8/libqtile/extension
copying libqtile/backend/x11/xcursors.py -> build/lib.linux-x86_64-3.8/libqtile/backend/x11
copying libqtile/backend/x11/xcursors_ffi_build.py -> build/lib.linux-x86_64-3.8/libqtile/backend/x11
copying libqtile/backend/x11/xcbq.py -> build/lib.linux-x86_64-3.8/libqtile/backend/x11
copying libqtile/backend/x11/core.py -> build/lib.linux-x86_64-3.8/libqtile/backend/x11
running egg_info
creating qtile.egg-info
writing qtile.egg-info/PKG-INFO
writing dependency_links to qtile.egg-info/dependency_links.txt
writing entry points to qtile.egg-info/entry_points.txt
writing requirements to qtile.egg-info/requires.txt
writing top-level names to qtile.egg-info/top_level.txt
writing manifest file 'qtile.egg-info/SOURCES.txt'
reading manifest file 'qtile.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files found matching '.coveragerc'
warning: no previously-included files found matching '.pylintrc'
warning: no previously-included files found matching 'tox.ini'
warning: no previously-included files found matching 'requirements.txt'
warning: no previously-included files found matching 'requirements-dev.txt'
warning: no previously-included files found matching 'Makefile'
warning: no previously-included files found matching 'dev.sh'
warning: no previously-included files found matching 'logo.png'
no previously-included directories found matching 'bin'
no previously-included directories found matching 'docs'
no previously-included directories found matching 'scripts'
no previously-included directories found matching 'rpm'
warning: no previously-included files matching '__pycache__' found under directory '*'
warning: no previously-included files matching '*.py[co]' found under directory '*'
warning: no previously-included files matching '*' found under directory 'stubs'
writing manifest file 'qtile.egg-info/SOURCES.txt'
copying libqtile/py.typed -> build/lib.linux-x86_64-3.8/libqtile
creating build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-caution-charging.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-caution.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-empty.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-full-charged.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-full-charging.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-full.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-good-charging.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-good.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-low-charging.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-low.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
copying libqtile/resources/battery-icons/battery-missing.png -> build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons
creating build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-bsp.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-columns.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-floating.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-matrix.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-max.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-monadtall.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-monadwide.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-ratiotile.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-slice.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-stack.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-tile.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-treetab.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-unknown.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-verticaltile.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-wmii.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
copying libqtile/resources/layout-icons/layout-zoomy.png -> build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons
generating cffi module 'build/lib.linux-x86_64-3.8/libqtile/_ffi_pango.py'
already up-to-date
generating cffi module 'build/lib.linux-x86_64-3.8/libqtile/backend/x11/_ffi_xcursors.py'
already up-to-date
running build_ext
generating cffi module 'build/temp.linux-x86_64-3.8/libqtile.widget._pulse_audio.c'
creating build/temp.linux-x86_64-3.8
building 'libqtile.widget._pulse_audio' extension
creating build/temp.linux-x86_64-3.8/build
creating build/temp.linux-x86_64-3.8/build/temp.linux-x86_64-3.8
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9/include/python3.8 -c build/temp.linux-x86_64-3.8/libqtile.widget._pulse_audio.c -o build/temp.linux-x86_64-3.8/build/temp.linux-x86_64-3.8/libqtile.widget._pulse_audio.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.19/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.19/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib build/temp.linux-x86_64-3.8/build/temp.linux-x86_64-3.8/libqtile.widget._pulse_audio.o -L/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9/lib -lpulse -o build/lib.linux-x86_64-3.8/libqtile/widget/_pulse_audio.abi3.so
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/py.typed -> build/bdist.linux-x86_64/wheel/libqtile
creating build/bdist.linux-x86_64/wheel/libqtile/extension
copying build/lib.linux-x86_64-3.8/libqtile/extension/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/extension
copying build/lib.linux-x86_64-3.8/libqtile/extension/base.py -> build/bdist.linux-x86_64/wheel/libqtile/extension
copying build/lib.linux-x86_64-3.8/libqtile/extension/command_set.py -> build/bdist.linux-x86_64/wheel/libqtile/extension
copying build/lib.linux-x86_64-3.8/libqtile/extension/dmenu.py -> build/bdist.linux-x86_64/wheel/libqtile/extension
copying build/lib.linux-x86_64-3.8/libqtile/extension/window_list.py -> build/bdist.linux-x86_64/wheel/libqtile/extension
creating build/bdist.linux-x86_64/wheel/libqtile/interactive
copying build/lib.linux-x86_64-3.8/libqtile/interactive/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/interactive
copying build/lib.linux-x86_64-3.8/libqtile/interactive/iqshell_kernel.py -> build/bdist.linux-x86_64/wheel/libqtile/interactive
copying build/lib.linux-x86_64-3.8/libqtile/interactive/iqshell_install.py -> build/bdist.linux-x86_64/wheel/libqtile/interactive
creating build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/base.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/bsp.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/columns.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/floating.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/matrix.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/max.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/ratiotile.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/slice.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/stack.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/tile.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/tree.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/verticaltile.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/xmonad.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
copying build/lib.linux-x86_64-3.8/libqtile/layout/zoomy.py -> build/bdist.linux-x86_64/wheel/libqtile/layout
creating build/bdist.linux-x86_64/wheel/libqtile/resources
creating build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-zoomy.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-wmii.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-verticaltile.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-unknown.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-treetab.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-tile.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-stack.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-slice.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-ratiotile.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-monadwide.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-monadtall.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-max.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-matrix.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-floating.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-columns.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/layout-icons/layout-bsp.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/layout-icons
creating build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-missing.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-low.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-low-charging.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-good.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-good-charging.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-full.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-full-charging.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-full-charged.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-empty.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-caution.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/battery-icons/battery-caution-charging.png -> build/bdist.linux-x86_64/wheel/libqtile/resources/battery-icons
copying build/lib.linux-x86_64-3.8/libqtile/resources/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/resources
copying build/lib.linux-x86_64-3.8/libqtile/resources/default_config.py -> build/bdist.linux-x86_64/wheel/libqtile/resources
creating build/bdist.linux-x86_64/wheel/libqtile/scripts
copying build/lib.linux-x86_64-3.8/libqtile/scripts/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/scripts
copying build/lib.linux-x86_64-3.8/libqtile/scripts/check.py -> build/bdist.linux-x86_64/wheel/libqtile/scripts
copying build/lib.linux-x86_64-3.8/libqtile/scripts/cmd_obj.py -> build/bdist.linux-x86_64/wheel/libqtile/scripts
copying build/lib.linux-x86_64-3.8/libqtile/scripts/main.py -> build/bdist.linux-x86_64/wheel/libqtile/scripts
copying build/lib.linux-x86_64-3.8/libqtile/scripts/start.py -> build/bdist.linux-x86_64/wheel/libqtile/scripts
copying build/lib.linux-x86_64-3.8/libqtile/scripts/run_cmd.py -> build/bdist.linux-x86_64/wheel/libqtile/scripts
copying build/lib.linux-x86_64-3.8/libqtile/scripts/shell.py -> build/bdist.linux-x86_64/wheel/libqtile/scripts
copying build/lib.linux-x86_64-3.8/libqtile/scripts/top.py -> build/bdist.linux-x86_64/wheel/libqtile/scripts
creating build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/_pulse_audio.abi3.so -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/backlight.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/base.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/battery.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/bitcoin_ticker.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/canto.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/caps_num_lock_indicator.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/check_updates.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/chord.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/clipboard.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/clock.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/cmus.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/countdown.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/cpu.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/crashme.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/currentlayout.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/currentscreen.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/debuginfo.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/df.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/generic_poll_text.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/gmail_checker.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/graph.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/groupbox.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/idlerpg.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/image.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/imapwidget.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/import_error.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/keyboardkbdd.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/keyboardlayout.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/khal_calendar.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/launchbar.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/maildir.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/memory.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/moc.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/mpd2widget.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/window_count.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/windowname.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/windowtabs.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/wlan.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/mpris2widget.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/net.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/notify.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/open_weather.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/pomodoro.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/prompt.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/pulse_volume.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/pulseaudio_ffi.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/quick_exit.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/sensors.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/sep.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/she.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/spacer.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/stock_ticker.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/systray.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/tasklist.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/textbox.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/volume.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/wallpaper.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
copying build/lib.linux-x86_64-3.8/libqtile/widget/widgetbox.py -> build/bdist.linux-x86_64/wheel/libqtile/widget
creating build/bdist.linux-x86_64/wheel/libqtile/command
copying build/lib.linux-x86_64-3.8/libqtile/command/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/command
copying build/lib.linux-x86_64-3.8/libqtile/command/base.py -> build/bdist.linux-x86_64/wheel/libqtile/command
copying build/lib.linux-x86_64-3.8/libqtile/command/client.py -> build/bdist.linux-x86_64/wheel/libqtile/command
copying build/lib.linux-x86_64-3.8/libqtile/command/graph.py -> build/bdist.linux-x86_64/wheel/libqtile/command
copying build/lib.linux-x86_64-3.8/libqtile/command/interface.py -> build/bdist.linux-x86_64/wheel/libqtile/command
creating build/bdist.linux-x86_64/wheel/libqtile/core
copying build/lib.linux-x86_64-3.8/libqtile/core/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/core
copying build/lib.linux-x86_64-3.8/libqtile/core/loop.py -> build/bdist.linux-x86_64/wheel/libqtile/core
copying build/lib.linux-x86_64-3.8/libqtile/core/manager.py -> build/bdist.linux-x86_64/wheel/libqtile/core
copying build/lib.linux-x86_64-3.8/libqtile/core/state.py -> build/bdist.linux-x86_64/wheel/libqtile/core
copying build/lib.linux-x86_64-3.8/libqtile/core/lifecycle.py -> build/bdist.linux-x86_64/wheel/libqtile/core
copying build/lib.linux-x86_64-3.8/libqtile/group.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/hook.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/images.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/ipc.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/lazy.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/log_utils.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/notify.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/pango_ffi_build.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/popup.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/scratchpad.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/sh.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/window.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/xkeysyms.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/bar.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/command_client.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/command_graph.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/command_interface.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/command_object.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/config.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/configurable.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/confreader.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/dgroups.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/drawer.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/pangocffi.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/utils.py -> build/bdist.linux-x86_64/wheel/libqtile
creating build/bdist.linux-x86_64/wheel/libqtile/backend
copying build/lib.linux-x86_64-3.8/libqtile/backend/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/backend
copying build/lib.linux-x86_64-3.8/libqtile/backend/base.py -> build/bdist.linux-x86_64/wheel/libqtile/backend
creating build/bdist.linux-x86_64/wheel/libqtile/backend/x11
copying build/lib.linux-x86_64-3.8/libqtile/backend/x11/core.py -> build/bdist.linux-x86_64/wheel/libqtile/backend/x11
copying build/lib.linux-x86_64-3.8/libqtile/backend/x11/xcbq.py -> build/bdist.linux-x86_64/wheel/libqtile/backend/x11
copying build/lib.linux-x86_64-3.8/libqtile/backend/x11/xcursors_ffi_build.py -> build/bdist.linux-x86_64/wheel/libqtile/backend/x11
copying build/lib.linux-x86_64-3.8/libqtile/backend/x11/xcursors.py -> build/bdist.linux-x86_64/wheel/libqtile/backend/x11
copying build/lib.linux-x86_64-3.8/libqtile/backend/x11/_ffi_xcursors.py -> build/bdist.linux-x86_64/wheel/libqtile/backend/x11
copying build/lib.linux-x86_64-3.8/libqtile/backend/x11/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile/backend/x11
copying build/lib.linux-x86_64-3.8/libqtile/_ffi_pango.py -> build/bdist.linux-x86_64/wheel/libqtile
copying build/lib.linux-x86_64-3.8/libqtile/__init__.py -> build/bdist.linux-x86_64/wheel/libqtile
running install_egg_info
Copying qtile.egg-info to build/bdist.linux-x86_64/wheel/qtile-0.17.0-py3.8.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/qtile-0.17.0.dist-info/WHEEL
creating 'dist/qtile-0.17.0-cp38-cp38-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'libqtile/__init__.py'
adding 'libqtile/_ffi_pango.py'
adding 'libqtile/bar.py'
adding 'libqtile/command_client.py'
adding 'libqtile/command_graph.py'
adding 'libqtile/command_interface.py'
adding 'libqtile/command_object.py'
adding 'libqtile/config.py'
adding 'libqtile/configurable.py'
adding 'libqtile/confreader.py'
adding 'libqtile/dgroups.py'
adding 'libqtile/drawer.py'
adding 'libqtile/group.py'
adding 'libqtile/hook.py'
adding 'libqtile/images.py'
adding 'libqtile/ipc.py'
adding 'libqtile/lazy.py'
adding 'libqtile/log_utils.py'
adding 'libqtile/notify.py'
adding 'libqtile/pango_ffi_build.py'
adding 'libqtile/pangocffi.py'
adding 'libqtile/popup.py'
adding 'libqtile/py.typed'
adding 'libqtile/scratchpad.py'
adding 'libqtile/sh.py'
adding 'libqtile/utils.py'
adding 'libqtile/window.py'
adding 'libqtile/xkeysyms.py'
adding 'libqtile/backend/__init__.py'
adding 'libqtile/backend/base.py'
adding 'libqtile/backend/x11/__init__.py'
adding 'libqtile/backend/x11/_ffi_xcursors.py'
adding 'libqtile/backend/x11/core.py'
adding 'libqtile/backend/x11/xcbq.py'
adding 'libqtile/backend/x11/xcursors.py'
adding 'libqtile/backend/x11/xcursors_ffi_build.py'
adding 'libqtile/command/__init__.py'
adding 'libqtile/command/base.py'
adding 'libqtile/command/client.py'
adding 'libqtile/command/graph.py'
adding 'libqtile/command/interface.py'
adding 'libqtile/core/__init__.py'
adding 'libqtile/core/lifecycle.py'
adding 'libqtile/core/loop.py'
adding 'libqtile/core/manager.py'
adding 'libqtile/core/state.py'
adding 'libqtile/extension/__init__.py'
adding 'libqtile/extension/base.py'
adding 'libqtile/extension/command_set.py'
adding 'libqtile/extension/dmenu.py'
adding 'libqtile/extension/window_list.py'
adding 'libqtile/interactive/__init__.py'
adding 'libqtile/interactive/iqshell_install.py'
adding 'libqtile/interactive/iqshell_kernel.py'
adding 'libqtile/layout/__init__.py'
adding 'libqtile/layout/base.py'
adding 'libqtile/layout/bsp.py'
adding 'libqtile/layout/columns.py'
adding 'libqtile/layout/floating.py'
adding 'libqtile/layout/matrix.py'
adding 'libqtile/layout/max.py'
adding 'libqtile/layout/ratiotile.py'
adding 'libqtile/layout/slice.py'
adding 'libqtile/layout/stack.py'
adding 'libqtile/layout/tile.py'
adding 'libqtile/layout/tree.py'
adding 'libqtile/layout/verticaltile.py'
adding 'libqtile/layout/xmonad.py'
adding 'libqtile/layout/zoomy.py'
adding 'libqtile/resources/__init__.py'
adding 'libqtile/resources/default_config.py'
adding 'libqtile/resources/battery-icons/battery-caution-charging.png'
adding 'libqtile/resources/battery-icons/battery-caution.png'
adding 'libqtile/resources/battery-icons/battery-empty.png'
adding 'libqtile/resources/battery-icons/battery-full-charged.png'
adding 'libqtile/resources/battery-icons/battery-full-charging.png'
adding 'libqtile/resources/battery-icons/battery-full.png'
adding 'libqtile/resources/battery-icons/battery-good-charging.png'
adding 'libqtile/resources/battery-icons/battery-good.png'
adding 'libqtile/resources/battery-icons/battery-low-charging.png'
adding 'libqtile/resources/battery-icons/battery-low.png'
adding 'libqtile/resources/battery-icons/battery-missing.png'
adding 'libqtile/resources/layout-icons/layout-bsp.png'
adding 'libqtile/resources/layout-icons/layout-columns.png'
adding 'libqtile/resources/layout-icons/layout-floating.png'
adding 'libqtile/resources/layout-icons/layout-matrix.png'
adding 'libqtile/resources/layout-icons/layout-max.png'
adding 'libqtile/resources/layout-icons/layout-monadtall.png'
adding 'libqtile/resources/layout-icons/layout-monadwide.png'
adding 'libqtile/resources/layout-icons/layout-ratiotile.png'
adding 'libqtile/resources/layout-icons/layout-slice.png'
adding 'libqtile/resources/layout-icons/layout-stack.png'
adding 'libqtile/resources/layout-icons/layout-tile.png'
adding 'libqtile/resources/layout-icons/layout-treetab.png'
adding 'libqtile/resources/layout-icons/layout-unknown.png'
adding 'libqtile/resources/layout-icons/layout-verticaltile.png'
adding 'libqtile/resources/layout-icons/layout-wmii.png'
adding 'libqtile/resources/layout-icons/layout-zoomy.png'
adding 'libqtile/scripts/__init__.py'
adding 'libqtile/scripts/check.py'
adding 'libqtile/scripts/cmd_obj.py'
adding 'libqtile/scripts/main.py'
adding 'libqtile/scripts/run_cmd.py'
adding 'libqtile/scripts/shell.py'
adding 'libqtile/scripts/start.py'
adding 'libqtile/scripts/top.py'
adding 'libqtile/widget/__init__.py'
adding 'libqtile/widget/_pulse_audio.abi3.so'
adding 'libqtile/widget/backlight.py'
adding 'libqtile/widget/base.py'
adding 'libqtile/widget/battery.py'
adding 'libqtile/widget/bitcoin_ticker.py'
adding 'libqtile/widget/canto.py'
adding 'libqtile/widget/caps_num_lock_indicator.py'
adding 'libqtile/widget/check_updates.py'
adding 'libqtile/widget/chord.py'
adding 'libqtile/widget/clipboard.py'
adding 'libqtile/widget/clock.py'
adding 'libqtile/widget/cmus.py'
adding 'libqtile/widget/countdown.py'
adding 'libqtile/widget/cpu.py'
adding 'libqtile/widget/crashme.py'
adding 'libqtile/widget/currentlayout.py'
adding 'libqtile/widget/currentscreen.py'
adding 'libqtile/widget/debuginfo.py'
adding 'libqtile/widget/df.py'
adding 'libqtile/widget/generic_poll_text.py'
adding 'libqtile/widget/gmail_checker.py'
adding 'libqtile/widget/graph.py'
adding 'libqtile/widget/groupbox.py'
adding 'libqtile/widget/idlerpg.py'
adding 'libqtile/widget/image.py'
adding 'libqtile/widget/imapwidget.py'
adding 'libqtile/widget/import_error.py'
adding 'libqtile/widget/keyboardkbdd.py'
adding 'libqtile/widget/keyboardlayout.py'
adding 'libqtile/widget/khal_calendar.py'
adding 'libqtile/widget/launchbar.py'
adding 'libqtile/widget/maildir.py'
adding 'libqtile/widget/memory.py'
adding 'libqtile/widget/moc.py'
adding 'libqtile/widget/mpd2widget.py'
adding 'libqtile/widget/mpris2widget.py'
adding 'libqtile/widget/net.py'
adding 'libqtile/widget/notify.py'
adding 'libqtile/widget/open_weather.py'
adding 'libqtile/widget/pomodoro.py'
adding 'libqtile/widget/prompt.py'
adding 'libqtile/widget/pulse_volume.py'
adding 'libqtile/widget/pulseaudio_ffi.py'
adding 'libqtile/widget/quick_exit.py'
adding 'libqtile/widget/sensors.py'
adding 'libqtile/widget/sep.py'
adding 'libqtile/widget/she.py'
adding 'libqtile/widget/spacer.py'
adding 'libqtile/widget/stock_ticker.py'
adding 'libqtile/widget/systray.py'
adding 'libqtile/widget/tasklist.py'
adding 'libqtile/widget/textbox.py'
adding 'libqtile/widget/volume.py'
adding 'libqtile/widget/wallpaper.py'
adding 'libqtile/widget/widgetbox.py'
adding 'libqtile/widget/window_count.py'
adding 'libqtile/widget/windowname.py'
adding 'libqtile/widget/windowtabs.py'
adding 'libqtile/widget/wlan.py'
adding 'qtile-0.17.0.dist-info/LICENSE'
adding 'qtile-0.17.0.dist-info/METADATA'
adding 'qtile-0.17.0.dist-info/WHEEL'
adding 'qtile-0.17.0.dist-info/entry_points.txt'
adding 'qtile-0.17.0.dist-info/top_level.txt'
adding 'qtile-0.17.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
glibPreInstallPhase
glibPreInstallPhase
glibPreInstallPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./qtile-0.17.0-cp38-cp38-linux_x86_64.whl
Requirement already satisfied: cffi>=1.1.0 in /nix/store/v7gvr1qkzzmgvl2kn27ik4qa3w2y3v9c-python3.8-cffi-1.14.5/lib/python3.8/site-packages (from qtile==0.17.0) (1.14.5)
Requirement already satisfied: xcffib>=0.8.1 in /nix/store/w001m900i44wcf2f89adj1rb44rqwql7-python3.8-xcffib-0.11.1/lib/python3.8/site-packages (from qtile==0.17.0) (0.11.1)
Requirement already satisfied: cairocffi[xcb]>=0.9.0 in /nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages (from qtile==0.17.0) (1.2.0)
Requirement already satisfied: pycparser in /nix/store/dbljgicq1dsjh7qbsi1v8whzmqcxyqqp-python3.8-pycparser-2.20/lib/python3.8/site-packages (from cffi>=1.1.0->qtile==0.17.0) (2.20)
Requirement already satisfied: six in /nix/store/nv3ryyaknp2g0qyjkmg4h83flqm0c0k3-python3.8-six-1.15.0/lib/python3.8/site-packages (from xcffib>=0.8.1->qtile==0.17.0) (1.15.0)
Installing collected packages: qtile
Successfully installed qtile-0.17.0
/build/source
/nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0/lib/python3.8/site-packages:/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9/lib/python3.8/site-packages:/nix/store/jpnsk2fvkxwrqvj24nsa3ig2syd3qva9-python3.8-setuptools-54.2.0/lib/python3.8/site-packages:/nix/store/163gxamzb7dd1hzqvj88z85qiaywdkr5-python3.8-wheel-0.36.2/lib/python3.8/site-packages:/nix/store/1lmv4cislj46z2b3am3b8qijzsrgjknb-python3.8-pip-21.0.1/lib/python3.8/site-packages:/nix/store/p4j6m706c2650n3kwk02fgq4x3nazz46-python3.8-pytest-6.2.3/lib/python3.8/site-packages:/nix/store/r5x6jwi371pd1f8sj034aw0rcmcgcphr-python3.8-atomicwrites-1.4.0/lib/python3.8/site-packages:/nix/store/wmwcw2216b4z09c7nq8nhf9kxpdp17pz-python3.8-attrs-20.3.0/lib/python3.8/site-packages:/nix/store/j7rkcjmd3aiwf9s5m30gq0wa0y6f56f4-python3.8-iniconfig-1.1.1/lib/python3.8/site-packages:/nix/store/4iqz5ni0140n4534hh2i4dg0q8j62d77-python3.8-more-itertools-8.7.0/lib/python3.8/site-packages:/nix/store/nv3ryyaknp2g0qyjkmg4h83flqm0c0k3-python3.8-six-1.15.0/lib/python3.8/site-packages:/nix/store/9xx21zq8ny2iy2fh4h4kkdl95ldjxfj5-python3.8-packaging-20.9/lib/python3.8/site-packages:/nix/store/chksr93g78kchpcgcv28anb3q3z3w83j-python3.8-pyparsing-2.4.7/lib/python3.8/site-packages:/nix/store/jyszgarjcpx643v4dvb4xh84kgkpq6r4-python3.8-pluggy-0.13.1/lib/python3.8/site-packages:/nix/store/2scc4bbfkgzvmh69av4db36w2kvmkjj6-python3.8-importlib-metadata-3.7.3/lib/python3.8/site-packages:/nix/store/qn77s48pkmxjsmmzmcgbhii50qmppir2-python3.8-toml-0.10.2/lib/python3.8/site-packages:/nix/store/jk2l7k0z17k5xylvkskd4n7pikqlyxgl-python3.8-zipp-3.4.1/lib/python3.8/site-packages:/nix/store/9s50j79g0hy3jgzn9a41gd43ihvxfq6l-python3.8-py-1.10.0/lib/python3.8/site-packages:/nix/store/bmbd0x0y6xj25xzzdm7zk9if9prx11hm-python3.8-wcwidth-0.2.5/lib/python3.8/site-packages:/nix/store/w001m900i44wcf2f89adj1rb44rqwql7-python3.8-xcffib-0.11.1/lib/python3.8/site-packages:/nix/store/dbljgicq1dsjh7qbsi1v8whzmqcxyqqp-python3.8-pycparser-2.20/lib/python3.8/site-packages:/nix/store/v7gvr1qkzzmgvl2kn27ik4qa3w2y3v9c-python3.8-cffi-1.14.5/lib/python3.8/site-packages:/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages:/nix/store/5a0wjx1av4jdchnd8z99yqb11g7b7r6j-python3.8-python-dateutil-2.8.1/lib/python3.8/site-packages:/nix/store/bsg48iic6p9ggvb2ik50kyi3f1d25vks-python3.8-dbus-python-1.2.16/lib/python3.8/site-packages:/nix/store/b0rfh5c52kqb349mx4yxyhxvx1zhxwxj-python3.8-python-mpd2-3.0.4/lib/python3.8/site-packages:/nix/store/7n7fkrdv33bkbyxshmwzm5928lsxalb5-python3.8-psutil-5.8.0/lib/python3.8/site-packages:/nix/store/sd9lijm863cgn31iim70vqzzbm1balqq-python3.8-pycairo-1.20.0/lib/python3.8/site-packages:/nix/store/z7vp53wjr0ql63kg7440lsvvc9lk1kyq-python3.8-pygobject-3.40.1/lib/python3.8/site-packages:/nix/store/df82hd386qq43w7384wghd7n7x4wcyrp-python3.8-pyxdg-0.27/lib/python3.8/site-packages:/nix/store/352fr9ks169ilpi90cijkwq4lwivz5j2-python3.8-setuptools_scm-6.0.1/lib/python3.8/site-packages
Finished executing pipInstallPhase
glibPreFixupPhase
glibPreFixupPhase
glibPreFixupPhase
giDiscoverSelf
gappsWrapperArgsHook
post-installation fixup
Wrapping program '/nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0/bin/.qtile-wrapped'
Wrapping program '/nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0/bin/qtile'
shrinking RPATHs of ELF executables and libraries in /nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0
shrinking /nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0/lib/python3.8/site-packages/libqtile/widget/_pulse_audio.abi3.so
strip is /nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0/lib  /nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0/bin
patching script interpreter paths in /nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0
checking for references to /build/ in /nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0...
Rewriting #!/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9/bin/python3.8 to #!/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9
wrapping `/nix/store/d9dphd4nm8xpkz483z9z4lf373d6f11p-qtile-0.17.0/bin/..qtile-wrapped-wrapped'...
Rewriting #! /nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/bash -e to #!/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9
Rewriting #! /nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/bash -e to #!/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9
Rewriting #! /nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/bash -e to #!/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
============================= test session starts ==============================
platform linux -- Python 3.8.9, pytest-6.2.3, py-1.10.0, pluggy-0.13.1 -- /nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9/bin/python3.8
cachedir: .pytest_cache
rootdir: /build/source, configfile: setup.cfg, testpaths: test
collected 443 items                                                            

test/test_bar.py::test_completion PASSED                                 [  0%]
test/test_bar.py::test_draw[GBConfig] PASSED                             [  0%]
test/test_bar.py::test_prompt[GBConfig] PASSED                           [  0%]
test/test_bar.py::test_event[GBConfig] PASSED                            [  0%]
test/test_bar.py::test_textbox[GBConfig] _XSERVTransmkdir: Owner of /tmp/.X11-unix should be set to root
PASSED                          [  1%]
test/test_bar.py::test_textbox_errors[GBConfig] PASSED                   [  1%]
test/test_bar.py::test_groupbox_button_press[GBConfig] PASSED            [  1%]
test/test_bar.py::test_geometry[GeomConf] PASSED                         [  1%]
test/test_bar.py::test_resize[GeomConf] PASSED                           [  2%]
test/test_bar.py::test_incompatible_widget PASSED                        [  2%]
test/test_bar.py::test_basic PASSED                                      [  2%]
test/test_bar.py::test_singlespacer /nix/store/3agk9wzamb0050cr7k6ivhix6533mv1l-xterm-367/bin/xterm: cannot load font "-misc-fixed-medium-r-semicondensed--13-120-75-75-c-60-iso10646-1"
PASSED                               [  2%]
test/test_bar.py::test_nospacer PASSED                                   [  2%]
test/test_check.py::test_check_default_config SKIPPED (needs mypy)       [  3%]
test/test_check.py::test_check_bad_syntax SKIPPED (needs mypy)           [  3%]
test/test_check.py::test_check_bad_key_arg SKIPPED (needs mypy)          [  3%]
test/test_check.py::test_check_good_key_arg SKIPPED (needs mypy)         [  3%]
test/test_check.py::test_check_bad_config_type SKIPPED (needs mypy)      [  4%]
test/test_check.py::test_extra_vars_are_ok SKIPPED (needs mypy)          [  4%]
test/test_command.py::test_layout_filter[CallConfig] PASSED              [  4%]
test/test_command.py::test_doc PASSED                                    [  4%]
test/test_command.py::test_commands PASSED                               [  4%]
test/test_command.py::test_command PASSED                                [  5%]
test/test_command.py::test_cmd_commands[ServerConfig] PASSED             [  5%]
test/test_command.py::test_call_unknown[ServerConfig] PASSED             [  5%]
test/test_command.py::test_items_qtile[ServerConfig] PASSED              [  5%]
test/test_command.py::test_select_qtile[ServerConfig] PASSED             [  6%]
test/test_command.py::test_items_group[ServerConfig] PASSED              [  6%]
test/test_command.py::test_select_group[ServerConfig] PASSED             [  6%]
test/test_command.py::test_items_screen[ServerConfig] PASSED             [  6%]
test/test_command.py::test_select_screen[ServerConfig] PASSED            [  6%]
test/test_command.py::test_items_bar[ServerConfig] PASSED                [  7%]
test/test_command.py::test_select_bar[ServerConfig] PASSED               [  7%]
test/test_command.py::test_items_layout[ServerConfig] PASSED             [  7%]
test/test_command.py::test_select_layout[ServerConfig] PASSED            [  7%]
test/test_command.py::test_items_window[ServerConfig] PASSED             [  8%]
test/test_command.py::test_select_window[ServerConfig] PASSED            [  8%]
test/test_command.py::test_items_widget[ServerConfig] PASSED             [  8%]
test/test_command.py::test_select_widget[ServerConfig] PASSED            [  8%]
test/test_command_graph.py::test_root_path PASSED                        [  9%]
test/test_command_graph.py::test_resolve_nodes PASSED                    [  9%]
test/test_command_graph.py::test_resolve_selections PASSED               [  9%]
test/test_command_graph.py::test_resolve_command PASSED                  [  9%]
test/test_config.py::test_validate PASSED                                [  9%]
test/test_config.py::test_syntaxerr PASSED                               [ 10%]
test/test_config.py::test_basic PASSED                                   [ 10%]
test/test_config.py::test_falls_back PASSED                              [ 10%]
test/test_config.py::test_ezkey PASSED                                   [ 10%]
test/test_config.py::test_ezclick_ezdrag PASSED                          [ 11%]
test/test_configurable.py::test_use_fallback PASSED                      [ 11%]
test/test_configurable.py::test_use_fallback_if_set_to_none PASSED       [ 11%]
test/test_configurable.py::test_dont_use_fallback_if_set PASSED          [ 11%]
test/test_fakescreen.py::test_basic[xephyr0-FakeScreenConfig] PASSED     [ 11%]
test/test_fakescreen.py::test_gaps[xephyr0-FakeScreenConfig] PASSED      [ 12%]
test/test_fakescreen.py::test_maximize_with_move_to_screen[xephyr0-FakeScreenConfig] PASSED [ 12%]
test/test_fakescreen.py::test_float_first_on_second_screen[xephyr0-FakeScreenConfig] PASSED [ 12%]
test/test_fakescreen.py::test_float_change_screens[xephyr0-FakeScreenConfig] PASSED [ 12%]
test/test_fakescreen.py::test_float_outside_edges[xephyr0-FakeScreenConfig] PASSED [ 13%]
test/test_fakescreen.py::test_hammer_tile[xephyr0-FakeScreenConfig] PASSED [ 13%]
test/test_fakescreen.py::test_hammer_ratio_tile[xephyr0-FakeScreenConfig] PASSED [ 13%]
test/test_fakescreen.py::test_ratio_to_fourth_screen[xephyr0-FakeScreenConfig] PASSED [ 13%]
test/test_hook.py::test_cannot_fire_unknown_event PASSED                 [ 13%]
test/test_hook.py::test_hook_calls_subscriber PASSED                     [ 14%]
test/test_hook.py::test_hook_calls_subscriber_async PASSED               [ 14%]
test/test_hook.py::test_hook_calls_subscriber_async_co PASSED            [ 14%]
test/test_hook.py::test_hook_calls_subscriber_async_in_existing_loop PASSED [ 14%]
test/test_hook.py::test_subscribers_can_be_added_removed PASSED          [ 15%]
test/test_hook.py::test_can_unsubscribe_from_hook PASSED                 [ 15%]
test/test_hook.py::test_can_subscribe_to_startup_hooks PASSED            [ 15%]
test/test_hook.py::test_can_update_by_selection_change PASSED            [ 15%]
test/test_hook.py::test_can_call_by_selection_notify PASSED              [ 16%]
test/test_images.py::test_get_cairo_surface[/build/source/test/data/svg/audio-volume-muted.svg] FAILED [ 16%]
test/test_images.py::test_get_cairo_surface[/build/source/test/data/png/battery-caution-charging.png] PASSED [ 16%]
test/test_images.py::test_get_cairo_surface[/build/source/test/data/png/audio-volume-muted.png] PASSED [ 16%]
test/test_images.py::test_get_cairo_surface[/build/source/test/data/comparison_images/audio-volume-muted_good.png] PASSED [ 16%]
test/test_images.py::test_get_cairo_surface[/build/source/test/data/comparison_images/audio-volume-muted_bad.png] PASSED [ 17%]
test/test_images.py::test_get_cairo_surface_bad_input PASSED             [ 17%]
test/test_images.py::TestImg::test_init[/build/source/test/data/svg/audio-volume-muted.svg] FAILED [ 17%]
test/test_images.py::TestImg::test_init[/build/source/test/data/png/battery-caution-charging.png] PASSED [ 17%]
test/test_images.py::TestImg::test_init[/build/source/test/data/png/audio-volume-muted.png] PASSED [ 18%]
test/test_images.py::TestImg::test_init[/build/source/test/data/comparison_images/audio-volume-muted_good.png] PASSED [ 18%]
test/test_images.py::TestImg::test_init[/build/source/test/data/comparison_images/audio-volume-muted_bad.png] PASSED [ 18%]
test/test_images.py::TestImg::test_from_path[/build/source/test/data/svg/audio-volume-muted.svg] FAILED [ 18%]
test/test_images.py::TestImg::test_from_path[/build/source/test/data/png/battery-caution-charging.png] PASSED [ 18%]
test/test_images.py::TestImg::test_from_path[/build/source/test/data/png/audio-volume-muted.png] PASSED [ 19%]
test/test_images.py::TestImg::test_from_path[/build/source/test/data/comparison_images/audio-volume-muted_good.png] PASSED [ 19%]
test/test_images.py::TestImg::test_from_path[/build/source/test/data/comparison_images/audio-volume-muted_bad.png] PASSED [ 19%]
test/test_images.py::TestImg::test_setting PASSED                        [ 19%]
test/test_images.py::TestImg::test_equality PASSED                       [ 20%]
test/test_images.py::TestImg::test_setting_negative_size PASSED          [ 20%]
test/test_images.py::TestImg::test_pattern[/build/source/test/data/svg/audio-volume-muted.svg] FAILED [ 20%]
test/test_images.py::TestImg::test_pattern[/build/source/test/data/png/battery-caution-charging.png] PASSED [ 20%]
test/test_images.py::TestImg::test_pattern[/build/source/test/data/png/audio-volume-muted.png] PASSED [ 20%]
test/test_images.py::TestImg::test_pattern[/build/source/test/data/comparison_images/audio-volume-muted_good.png] PASSED [ 21%]
test/test_images.py::TestImg::test_pattern[/build/source/test/data/comparison_images/audio-volume-muted_bad.png] PASSED [ 21%]
test/test_images.py::TestImg::test_pattern_resize[/build/source/test/data/png/battery-caution-charging.png] PASSED [ 21%]
test/test_images.py::TestImg::test_pattern_resize[/build/source/test/data/png/audio-volume-muted.png] PASSED [ 21%]
test/test_images.py::TestImg::test_pattern_resize[/build/source/test/data/comparison_images/audio-volume-muted_good.png] PASSED [ 22%]
test/test_images.py::TestImg::test_pattern_resize[/build/source/test/data/comparison_images/audio-volume-muted_bad.png] PASSED [ 22%]
test/test_images.py::TestImg::test_pattern_rotate[/build/source/test/data/svg/audio-volume-muted.svg] FAILED [ 22%]
test/test_images.py::TestImg::test_pattern_rotate[/build/source/test/data/png/battery-caution-charging.png] PASSED [ 22%]
test/test_images.py::TestImg::test_pattern_rotate[/build/source/test/data/png/audio-volume-muted.png] PASSED [ 23%]
test/test_images.py::TestImg::test_pattern_rotate[/build/source/test/data/comparison_images/audio-volume-muted_good.png] PASSED [ 23%]
test/test_images.py::TestImg::test_pattern_rotate[/build/source/test/data/comparison_images/audio-volume-muted_bad.png] PASSED [ 23%]
test/test_images.py::TestImgScale::test_scale PASSED                     [ 23%]
test/test_images.py::TestImgScale::test_scale_rounding PASSED            [ 23%]
test/test_images.py::TestImgScale::test_scale_width_lock PASSED          [ 24%]
test/test_images.py::TestImgScale::test_scale_height_lock PASSED         [ 24%]
test/test_images.py::TestImgScale::test_scale_fail_lock PASSED           [ 24%]
test/test_images.py::TestImgScale::test_scale_fail PASSED                [ 24%]
test/test_images.py::TestImgResize::test_resize PASSED                   [ 25%]
test/test_images.py::TestImgResize::test_resize_width PASSED             [ 25%]
test/test_images.py::TestImgResize::test_resize_height PASSED            [ 25%]
test/test_images.py::TestLoader::test_audio_volume_muted PASSED          [ 25%]
test/test_images.py::TestLoader::test_audio_volume_muted_png PASSED      [ 25%]
test/test_images.py::TestLoader::test_load_file_missing PASSED           [ 26%]
test/test_images2.py::test_svg_scaling[/build/source/test/data/svg/audio-volume-muted.svg] SKIPPED [ 26%]
test/test_manager.py::test_screen_dim[ManagerConfig] PASSED              [ 26%]
test/test_manager.py::test_clone_dim[ManagerConfig-xephyr0] PASSED       [ 26%]
test/test_manager.py::test_minimal[xephyr0] PASSED                       [ 27%]
test/test_manager.py::test_events[xephyr0-ManagerConfig] PASSED          [ 27%]
test/test_manager.py::test_keypress[xephyr0-ManagerConfig] PASSED        [ 27%]
test/test_manager.py::test_too_few_groups[xephyr0-TooFewGroupsConfig] PASSED [ 27%]
test/test_manager.py::test_immediate_chord[xephyr0-_ChordsConfig] PASSED [ 27%]
test/test_manager.py::test_mode_chord[xephyr0-_ChordsConfig] PASSED      [ 28%]
test/test_manager.py::test_spawn[xephyr0-ManagerConfig] PASSED           [ 28%]
test/test_manager.py::test_spawn_list[xephyr0-ManagerConfig] PASSED      [ 28%]
test/test_manager.py::test_kill_window[xephyr0-ManagerConfig] PASSED     [ 28%]
test/test_manager.py::test_kill_other[xephyr0-ManagerConfig] PASSED      [ 29%]
test/test_manager.py::test_kill_via_message[xephyr0-ManagerConfig] PASSED [ 29%]
test/test_manager.py::test_change_state_via_message[xephyr0-ManagerConfig] PASSED [ 29%]
test/test_manager.py::test_regression_groupswitch[xephyr0-ManagerConfig] PASSED [ 29%]
test/test_manager.py::test_next_layout[xephyr0-ManagerConfig] PASSED     [ 30%]
test/test_manager.py::test_setlayout[xephyr0-ManagerConfig] PASSED       [ 30%]
test/test_manager.py::test_to_layout_index[xephyr0-ManagerConfig] PASSED [ 30%]
test/test_manager.py::test_adddelgroup[xephyr0-ManagerConfig] PASSED     [ 30%]
test/test_manager.py::test_delgroup[xephyr0-ManagerConfig] PASSED        [ 30%]
test/test_manager.py::test_nextprevgroup[xephyr0-ManagerConfig] PASSED   [ 31%]
test/test_manager.py::test_toggle_group[xephyr0-ManagerConfig] PASSED    [ 31%]
test/test_manager.py::test_inspect_xeyes[xephyr0-ManagerConfig] PASSED   [ 31%]
test/test_manager.py::test_inspect_xclock[xephyr0-ManagerConfig] PASSED  [ 31%]
test/test_manager.py::test_match[xephyr0-ManagerConfig] PASSED           [ 32%]
test/test_manager.py::test_default_float[xephyr0-ManagerConfig] FAILED   [ 32%]
test/test_manager.py::test_last_float_size[xephyr0-ManagerConfig] PASSED [ 32%]
test/test_manager.py::test_float_max_min_combo[xephyr0-ManagerConfig] PASSED [ 32%]
test/test_manager.py::test_toggle_fullscreen[xephyr0-ManagerConfig] PASSED [ 32%]
test/test_manager.py::test_toggle_max[xephyr0-ManagerConfig] PASSED      [ 33%]
test/test_manager.py::test_toggle_min[xephyr0-ManagerConfig] PASSED      [ 33%]
test/test_manager.py::test_toggle_floating[xephyr0-ManagerConfig] PASSED [ 33%]
test/test_manager.py::test_floating_focus[xephyr0-ManagerConfig] PASSED  [ 33%]
test/test_manager.py::test_move_floating[xephyr0-ManagerConfig] PASSED   [ 34%]
test/test_manager.py::test_screens[xephyr0-ManagerConfig] PASSED         [ 34%]
test/test_manager.py::test_focus_stays_on_layout_switch[xephyr0-ManagerConfig] PASSED [ 34%]
test/test_manager.py::test_xeyes[xephyr0-BareConfig] PASSED              [ 34%]
test/test_manager.py::test_xeyes[xephyr0-ManagerConfig] PASSED           [ 34%]
test/test_manager.py::test_xcalc[xephyr0-BareConfig] PASSED              [ 35%]
test/test_manager.py::test_xcalc[xephyr0-ManagerConfig] PASSED           [ 35%]
test/test_manager.py::test_xcalc_kill_window[xephyr0-BareConfig] PASSED  [ 35%]
test/test_manager.py::test_xcalc_kill_window[xephyr0-ManagerConfig] PASSED [ 35%]
test/test_manager.py::test_map_request[xephyr0-BareConfig] PASSED        [ 36%]
test/test_manager.py::test_map_request[xephyr0-ManagerConfig] PASSED     [ 36%]
test/test_manager.py::test_unmap[xephyr0-BareConfig] PASSED              [ 36%]
test/test_manager.py::test_unmap[xephyr0-ManagerConfig] PASSED           [ 36%]
test/test_manager.py::test_setgroup[xephyr0-BareConfig] PASSED           [ 37%]
test/test_manager.py::test_setgroup[xephyr0-ManagerConfig] PASSED        [ 37%]
test/test_manager.py::test_unmap_noscreen[xephyr0-BareConfig] PASSED     [ 37%]
test/test_manager.py::test_unmap_noscreen[xephyr0-ManagerConfig] PASSED  [ 37%]
test/test_scratchpad.py::test_toggling[ScratchPadBaseConfic-xephyr0] PASSED [ 37%]
test/test_scratchpad.py::test_focus_cycle[ScratchPadBaseConfic-xephyr0] PASSED [ 38%]
test/test_scratchpad.py::test_focus_lost_hide[ScratchPadBaseConfic-xephyr0] PASSED [ 38%]
test/test_scratchpad.py::test_kill[ScratchPadBaseConfic-xephyr0] PASSED  [ 38%]
test/test_scratchpad.py::test_floating_toggle[ScratchPadBaseConfic-xephyr0] PASSED [ 38%]
test/test_scratchpad.py::test_stepping_between_groups_should_skip_scratchpads[ScratchPadBaseConfic-xephyr0] PASSED [ 39%]
test/layouts/test_bsp.py::test_bsp_window_focus_cycle[BspConfig-xephyr0] PASSED [ 39%]
test/layouts/test_columns.py::test_columns_window_focus_cycle[ColumnsConfig-xephyr0] PASSED [ 39%]
test/layouts/test_floating.py::test_float_next_prev_window[FloatingConfig-xephyr0] PASSED [ 39%]
test/layouts/test_matrix.py::test_matrix_simple[MatrixConfig-xephyr0] PASSED [ 39%]
test/layouts/test_matrix.py::test_matrix_navigation[MatrixConfig-xephyr0] PASSED [ 40%]
test/layouts/test_matrix.py::test_matrix_add_remove_columns[MatrixConfig-xephyr0] PASSED [ 40%]
test/layouts/test_matrix.py::test_matrix_window_focus_cycle[MatrixConfig-xephyr0] PASSED [ 40%]
test/layouts/test_matrix.py::test_matrix_next_no_clients[MatrixConfig-xephyr0] PASSED [ 40%]
test/layouts/test_matrix.py::test_matrix_previous_no_clients[MatrixConfig-xephyr0] PASSED [ 41%]
test/layouts/test_max.py::test_max_simple[MaxConfig-xephyr0] PASSED      [ 41%]
test/layouts/test_max.py::test_max_updown[MaxConfig-xephyr0] PASSED      [ 41%]
test/layouts/test_max.py::test_max_remove[MaxConfig-xephyr0] PASSED      [ 41%]
test/layouts/test_max.py::test_max_window_focus_cycle[MaxConfig-xephyr0] PASSED [ 41%]
test/layouts/test_ratiotile.py::test_ratiotile_add_windows[RatioTileConfig-xephyr0] PASSED [ 42%]
test/layouts/test_ratiotile.py::test_ratiotile_add_windows_golden_ratio[RatioTileConfig-xephyr0] PASSED [ 42%]
test/layouts/test_ratiotile.py::test_ratiotile_basic[RatioTileConfig-xephyr0] PASSED [ 42%]
test/layouts/test_ratiotile.py::test_ratiotile_window_focus_cycle[RatioTileConfig-xephyr0] PASSED [ 42%]
test/layouts/test_slice.py::test_no_slice[SliceConfig-xephyr0] PASSED    [ 43%]
test/layouts/test_slice.py::test_slice_first[SliceConfig-xephyr0] PASSED [ 43%]
test/layouts/test_slice.py::test_slice_last[SliceConfig-xephyr0] PASSED  [ 43%]
test/layouts/test_slice.py::test_slice_focus[SliceConfig-xephyr0] PASSED [ 43%]
test/layouts/test_slice.py::test_all_slices[SliceConfig-xephyr0] PASSED  [ 44%]
test/layouts/test_slice.py::test_command_propagation[SliceConfig-xephyr0] PASSED [ 44%]
test/layouts/test_stack.py::test_stack_commands[StackConfig-xephyr0] PASSED [ 44%]
test/layouts/test_stack.py::test_stack_cmd_down[StackConfig-xephyr0] PASSED [ 44%]
test/layouts/test_stack.py::test_stack_addremove[StackConfig-xephyr0] PASSED [ 44%]
test/layouts/test_stack.py::test_stack_rotation[StackConfig-xephyr0] PASSED [ 45%]
test/layouts/test_stack.py::test_stack_nextprev[StackConfig-xephyr0] PASSED [ 45%]
test/layouts/test_stack.py::test_stack_window_removal[StackConfig-xephyr0] PASSED [ 45%]
test/layouts/test_stack.py::test_stack_split[StackConfig-xephyr0] PASSED [ 45%]
test/layouts/test_stack.py::test_stack_shuffle[StackConfig-xephyr0] PASSED [ 46%]
test/layouts/test_stack.py::test_stack_client_to[StackConfig-xephyr0] PASSED [ 46%]
test/layouts/test_stack.py::test_stack_info[StackConfig-xephyr0] PASSED  [ 46%]
test/layouts/test_stack.py::test_stack_window_focus_cycle[StackConfig-xephyr0] PASSED [ 46%]
test/layouts/test_tile.py::test_tile_updown[TileConfig-xephyr0] PASSED   [ 46%]
test/layouts/test_tile.py::test_tile_nextprev[TileConfig-xephyr0] PASSED [ 47%]
test/layouts/test_tile.py::test_tile_master_and_slave[TileConfig-xephyr0] PASSED [ 47%]
test/layouts/test_tile.py::test_tile_remove[TileConfig-xephyr0] PASSED   [ 47%]
test/layouts/test_tile.py::test_tile_window_focus_cycle[TileConfig-xephyr0] PASSED [ 47%]
test/layouts/test_treetab.py::test_window[TreeTabConfig-xephyr0] PASSED  [ 48%]
test/layouts/test_treetab.py::test_sort_windows[TreeTabConfig-xephyr0] PASSED [ 48%]
test/layouts/test_verticaltile.py::test_verticaltile_simple[VerticalTileConfig-xephyr0] PASSED [ 48%]
test/layouts/test_verticaltile.py::test_verticaltile_maximize[VerticalTileConfig-xephyr0] PASSED [ 48%]
test/layouts/test_verticaltile.py::test_verticaltile_window_focus_cycle[VerticalTileConfig-xephyr0] PASSED [ 48%]
test/layouts/test_xmonad.py::test_tall_add_clients[MonadTallConfig-xephyr0] PASSED [ 49%]
test/layouts/test_xmonad.py::test_wide_add_clients[MonadWideConfig-xephyr0] PASSED [ 49%]
test/layouts/test_xmonad.py::test_tall_margins[MonadTallMarginsConfig-xephyr0] PASSED [ 49%]
test/layouts/test_xmonad.py::test_wide_margins[MonadWideMarginsConfig-xephyr0] PASSED [ 49%]
test/layouts/test_xmonad.py::test_tall_growmain_solosecondary[MonadTallConfig-xephyr0] PASSED [ 50%]
test/layouts/test_xmonad.py::test_wide_growmain_solosecondary[MonadWideConfig-xephyr0] PASSED [ 50%]
test/layouts/test_xmonad.py::test_tall_growmain_multiplesecondary[MonadTallConfig-xephyr0] PASSED [ 50%]
test/layouts/test_xmonad.py::test_wide_growmain_multiplesecondary[MonadWideConfig-xephyr0] PASSED [ 50%]
test/layouts/test_xmonad.py::test_tall_growsecondary_solosecondary[MonadTallConfig-xephyr0] PASSED [ 51%]
test/layouts/test_xmonad.py::test_wide_growsecondary_solosecondary[MonadWideConfig-xephyr0] PASSED [ 51%]
test/layouts/test_xmonad.py::test_tall_growsecondary_multiplesecondary[MonadTallConfig-xephyr0] PASSED [ 51%]
test/layouts/test_xmonad.py::test_wide_growsecondary_multiplesecondary[MonadWideConfig-xephyr0] PASSED [ 51%]
test/layouts/test_xmonad.py::test_tall_flip[MonadTallConfig-xephyr0] PASSED [ 51%]
test/layouts/test_xmonad.py::test_wide_flip[MonadWideConfig-xephyr0] PASSED [ 52%]
test/layouts/test_xmonad.py::test_tall_shuffle[MonadTallConfig-xephyr0] PASSED [ 52%]
test/layouts/test_xmonad.py::test_wide_shuffle[MonadWideConfig-xephyr0] PASSED [ 52%]
test/layouts/test_xmonad.py::test_tall_swap[MonadTallConfig-xephyr0] PASSED [ 52%]
test/layouts/test_xmonad.py::test_wide_swap[MonadWideConfig-xephyr0] PASSED [ 53%]
test/layouts/test_xmonad.py::test_tall_window_focus_cycle[MonadTallConfig-xephyr0] PASSED [ 53%]
test/layouts/test_xmonad.py::test_wide_window_focus_cycle[MonadWideConfig-xephyr0] PASSED [ 53%]
test/layouts/test_zoomy.py::test_zoomy_one[ZoomyConfig-xephyr0] PASSED   [ 53%]
test/layouts/test_zoomy.py::test_zoomy_window_focus_cycle[ZoomyConfig-xephyr0] PASSED [ 53%]
test/test_manager.py::test_to_screen[ManagerConfig] PASSED               [ 54%]
test/test_manager.py::test_togroup[ManagerConfig] PASSED                 [ 54%]
test/test_manager.py::test_resize[ManagerConfig] PASSED                  [ 54%]
test/test_manager.py::test_too_few_groups[xephyr1-TooFewGroupsConfig] PASSED [ 54%]
test/test_manager.py::test_xeyes[xephyr1-BareConfig] PASSED              [ 55%]
test/test_manager.py::test_xeyes[xephyr1-ManagerConfig] PASSED           [ 55%]
test/test_manager.py::test_xcalc[xephyr1-BareConfig] PASSED              [ 55%]
test/test_manager.py::test_xcalc[xephyr1-ManagerConfig] PASSED           [ 55%]
test/test_manager.py::test_xcalc_kill_window[xephyr1-BareConfig] PASSED  [ 55%]
test/test_manager.py::test_xcalc_kill_window[xephyr1-ManagerConfig] PASSED [ 56%]
test/test_manager.py::test_map_request[xephyr1-BareConfig] PASSED        [ 56%]
test/test_manager.py::test_map_request[xephyr1-ManagerConfig] PASSED     [ 56%]
test/test_manager.py::test_unmap[xephyr1-BareConfig] PASSED              [ 56%]
test/test_manager.py::test_unmap[xephyr1-ManagerConfig] PASSED           [ 57%]
test/test_manager.py::test_setgroup[xephyr1-BareConfig] PASSED           [ 57%]
test/test_manager.py::test_setgroup[xephyr1-ManagerConfig] PASSED        [ 57%]
test/test_manager.py::test_unmap_noscreen[xephyr1-BareConfig] PASSED     [ 57%]
test/test_manager.py::test_unmap_noscreen[xephyr1-ManagerConfig] PASSED  [ 58%]
test/test_manager.py::test_static[ManagerConfig] PASSED                  [ 58%]
test/test_manager.py::test_dx PASSED                                     [ 58%]
test/test_manager.py::test_dwidth PASSED                                 [ 58%]
test/test_manager.py::test_dy PASSED                                     [ 58%]
test/test_manager.py::test_dheight PASSED                                [ 59%]
test/test_manager.py::test_clientnew_config[ClientNewStaticConfig] PASSED [ 59%]
test/test_manager.py::test_togroup_config[ToGroupConfig] PASSED          [ 59%]
test/test_manager.py::test_color_pixel[ManagerConfig] PASSED             [ 59%]
test/test_manager.py::test_change_loglevel[ManagerConfig] PASSED         [ 60%]
test/test_manager.py::test_user_position[ManagerConfig] FAILED           [ 60%]
test/test_manager.py::test_only_one_focus[ManagerConfig] FAILED          [ 60%]
test/test_manager.py::test_only_wm_protocols_focus[ManagerConfig] FAILED [ 60%]
test/test_manager.py::test_only_input_hint_focus[ManagerConfig] FAILED   [ 60%]
test/test_manager.py::test_no_focus[ManagerConfig] FAILED                [ 61%]
test/test_manager.py::test_hints_setting_unsetting[ManagerConfig] FAILED [ 61%]
test/test_manager.py::test_strut_handling[ManagerConfig] FAILED          [ 61%]
test/test_manager.py::test_bring_front_click[ManagerConfig-False] PASSED [ 61%]
test/test_manager.py::test_bring_front_click[BringFrontClickConfig-True] PASSED [ 62%]
test/test_manager.py::test_bring_front_click[BringFrontClickFloatingOnlyConfig-floating_only] PASSED [ 62%]
test/test_manager.py::test_cursor_warp[CursorWarpConfig] PASSED          [ 62%]
test/test_popup.py::test_popup_focus[BareConfig] PASSED                  [ 62%]
test/test_qtile_cmd.py::test_qtile_cmd[ServerConfig] FAILED              [ 62%]
test/test_sh.py::test_columnize[ShConfig] PASSED                         [ 63%]
test/test_sh.py::test_ls[ShConfig] PASSED                                [ 63%]
test/test_sh.py::test_do_cd[ShConfig] PASSED                             [ 63%]
test/test_sh.py::test_call[ShConfig] PASSED                              [ 63%]
test/test_sh.py::test_complete[ShConfig] PASSED                          [ 64%]
test/test_sh.py::test_help[ShConfig] PASSED                              [ 64%]
test/test_utils.py::test_rgb_from_hex_number PASSED                      [ 64%]
test/test_utils.py::test_rgb_from_hex_string PASSED                      [ 64%]
test/test_utils.py::test_rgb_from_hex_number_with_alpha PASSED           [ 65%]
test/test_utils.py::test_rgb_from_hex_string_with_alpha PASSED           [ 65%]
test/test_utils.py::test_rgb_from_hex_number_with_hex_alpha PASSED       [ 65%]
test/test_utils.py::test_rgb_from_hex_string_with_hex_alpha PASSED       [ 65%]
test/test_utils.py::test_rgb_from_base10_tuple PASSED                    [ 65%]
test/test_utils.py::test_rgb_from_base10_tuple_with_alpha PASSED         [ 66%]
test/test_utils.py::test_scrub_to_utf8 PASSED                            [ 66%]
test/test_utils.py::test_shuffle PASSED                                  [ 66%]
test/test_utils.py::test_guess_terminal_accepts_a_preference PASSED      [ 66%]
test/test_utils.py::test_guess_terminal_accepts_a_list_of_preferences PASSED [ 67%]
test/test_utils.py::test_guess_terminal_falls_back_to_defaults PASSED    [ 67%]
test/test_utils.py::TestScanFiles::test_audio_volume_muted PASSED        [ 67%]
test/test_utils.py::TestScanFiles::test_only_svg PASSED                  [ 67%]
test/test_utils.py::TestScanFiles::test_multiple PASSED                  [ 67%]
test/test_window.py::test_margin[BareConfig] PASSED                      [ 68%]
test/test_window.py::test_no_size_hint[BareConfig] PASSED                [ 68%]
test/test_window.py::test_min_size_hint[BareConfig] FAILED               [ 68%]
test/test_window.py::test_min_size_hint_no_flag[BareConfig] FAILED       [ 68%]
test/test_window.py::test_max_size_hint[BareConfig] FAILED               [ 69%]
test/test_window.py::test_max_size_hint_no_flag[BareConfig] FAILED       [ 69%]
test/test_window.py::test_both_size_hints[BareConfig] FAILED             [ 69%]
test/backend/test_backend.py::test_get_core_x11 PASSED                   [ 69%]
test/backend/test_backend.py::test_get_core_bad PASSED                   [ 69%]
test/backend/x11/test_xcbq.py::test_new_window PASSED                    [ 70%]
test/backend/x11/test_xcbq.py::test_masks PASSED                         [ 70%]
test/backend/x11/test_xcbq.py::test_translate_masks PASSED               [ 70%]
test/backend/x11/test_xcore.py::test_keys PASSED                         [ 70%]
test/backend/x11/test_xcore.py::test_no_two_qtiles PASSED                [ 71%]
test/layouts/test_common.py::test_window_types[Bsp] PASSED               [ 71%]
test/layouts/test_common.py::test_window_types[Columns] PASSED           [ 71%]
test/layouts/test_common.py::test_window_types[Floating] PASSED          [ 71%]
test/layouts/test_common.py::test_window_types[Matrix] PASSED            [ 72%]
test/layouts/test_common.py::test_window_types[Max] PASSED               [ 72%]
test/layouts/test_common.py::test_window_types[MonadTall] PASSED         [ 72%]
test/layouts/test_common.py::test_window_types[MonadWide] PASSED         [ 72%]
test/layouts/test_common.py::test_window_types[RatioTile] PASSED         [ 72%]
test/layouts/test_common.py::test_window_types[Stack] PASSED             [ 73%]
test/layouts/test_common.py::test_window_types[Tile] PASSED              [ 73%]
test/layouts/test_common.py::test_window_types[TreeTab] PASSED           [ 73%]
test/layouts/test_common.py::test_window_types[VerticalTile] PASSED      [ 73%]
test/layouts/test_common.py::test_window_types[Zoomy] PASSED             [ 74%]
test/layouts/test_common.py::test_focus_cycle[Bsp] PASSED                [ 74%]
test/layouts/test_common.py::test_focus_cycle[Columns] PASSED            [ 74%]
test/layouts/test_common.py::test_focus_cycle[Floating] PASSED           [ 74%]
test/layouts/test_common.py::test_focus_cycle[Matrix] PASSED             [ 74%]
test/layouts/test_common.py::test_focus_cycle[Max] PASSED                [ 75%]
test/layouts/test_common.py::test_focus_cycle[MonadTall] PASSED          [ 75%]
test/layouts/test_common.py::test_focus_cycle[MonadWide] PASSED          [ 75%]
test/layouts/test_common.py::test_focus_cycle[RatioTile] PASSED          [ 75%]
test/layouts/test_common.py::test_focus_cycle[Stack] PASSED              [ 76%]
test/layouts/test_common.py::test_focus_cycle[Tile] PASSED               [ 76%]
test/layouts/test_common.py::test_focus_cycle[TreeTab] PASSED            [ 76%]
test/layouts/test_common.py::test_focus_cycle[VerticalTile] PASSED       [ 76%]
test/layouts/test_common.py::test_focus_cycle[Zoomy] PASSED              [ 76%]
test/layouts/test_common.py::test_focus_back[Bsp] PASSED                 [ 77%]
test/layouts/test_common.py::test_focus_back[Columns] PASSED             [ 77%]
test/layouts/test_common.py::test_focus_back[Floating] PASSED            [ 77%]
test/layouts/test_common.py::test_focus_back[Matrix] PASSED              [ 77%]
test/layouts/test_common.py::test_focus_back[Max] PASSED                 [ 78%]
test/layouts/test_common.py::test_focus_back[MonadTall] PASSED           [ 78%]
test/layouts/test_common.py::test_focus_back[MonadWide] PASSED           [ 78%]
test/layouts/test_common.py::test_focus_back[RatioTile] PASSED           [ 78%]
test/layouts/test_common.py::test_focus_back[Stack] PASSED               [ 79%]
test/layouts/test_common.py::test_focus_back[Tile] PASSED                [ 79%]
test/layouts/test_common.py::test_focus_back[TreeTab] PASSED             [ 79%]
test/layouts/test_common.py::test_focus_back[VerticalTile] PASSED        [ 79%]
test/layouts/test_common.py::test_focus_back[Zoomy] PASSED               [ 79%]
test/layouts/test_common.py::test_focus_change_event[Bsp] PASSED         [ 80%]
test/layouts/test_common.py::test_focus_change_event[Columns] PASSED     [ 80%]
test/layouts/test_common.py::test_focus_change_event[Floating] PASSED    [ 80%]
test/layouts/test_common.py::test_focus_change_event[Matrix] PASSED      [ 80%]
test/layouts/test_common.py::test_focus_change_event[Max] PASSED         [ 81%]
test/layouts/test_common.py::test_focus_change_event[MonadTall] PASSED   [ 81%]
test/layouts/test_common.py::test_focus_change_event[MonadWide] PASSED   [ 81%]
test/layouts/test_common.py::test_focus_change_event[RatioTile] PASSED   [ 81%]
test/layouts/test_common.py::test_focus_change_event[Stack] PASSED       [ 81%]
test/layouts/test_common.py::test_focus_change_event[Tile] PASSED        [ 82%]
test/layouts/test_common.py::test_focus_change_event[TreeTab] PASSED     [ 82%]
test/layouts/test_common.py::test_focus_change_event[VerticalTile] PASSED [ 82%]
test/layouts/test_common.py::test_focus_change_event[Zoomy] PASSED       [ 82%]
test/layouts/test_common.py::test_remove[Bsp] PASSED                     [ 83%]
test/layouts/test_common.py::test_remove[Columns] PASSED                 [ 83%]
test/layouts/test_common.py::test_remove[Floating] PASSED                [ 83%]
test/layouts/test_common.py::test_remove[Matrix] PASSED                  [ 83%]
test/layouts/test_common.py::test_remove[Max] PASSED                     [ 83%]
test/layouts/test_common.py::test_remove[MonadTall] PASSED               [ 84%]
test/layouts/test_common.py::test_remove[MonadWide] PASSED               [ 84%]
test/layouts/test_common.py::test_remove[RatioTile] PASSED               [ 84%]
test/layouts/test_common.py::test_remove[Stack] PASSED                   [ 84%]
test/layouts/test_common.py::test_remove[Tile] PASSED                    [ 85%]
test/layouts/test_common.py::test_remove[TreeTab] PASSED                 [ 85%]
test/layouts/test_common.py::test_remove[VerticalTile] PASSED            [ 85%]
test/layouts/test_common.py::test_remove[Zoomy] PASSED                   [ 85%]
test/layouts/test_common.py::test_remove_floating[Bsp] PASSED            [ 86%]
test/layouts/test_common.py::test_remove_floating[Columns] PASSED        [ 86%]
test/layouts/test_common.py::test_remove_floating[Floating] PASSED       [ 86%]
test/layouts/test_common.py::test_remove_floating[Matrix] PASSED         [ 86%]
test/layouts/test_common.py::test_remove_floating[Max] PASSED            [ 86%]
test/layouts/test_common.py::test_remove_floating[MonadTall] PASSED      [ 87%]
test/layouts/test_common.py::test_remove_floating[MonadWide] PASSED      [ 87%]
test/layouts/test_common.py::test_remove_floating[RatioTile] PASSED      [ 87%]
test/layouts/test_common.py::test_remove_floating[Stack] PASSED          [ 87%]
test/layouts/test_common.py::test_remove_floating[Tile] PASSED           [ 88%]
test/layouts/test_common.py::test_remove_floating[TreeTab] PASSED        [ 88%]
test/layouts/test_common.py::test_remove_floating[VerticalTile] PASSED   [ 88%]
test/layouts/test_common.py::test_remove_floating[Zoomy] PASSED          [ 88%]
test/layouts/test_common.py::test_desktop_notifications[Bsp] PASSED      [ 88%]
test/layouts/test_common.py::test_desktop_notifications[Columns] PASSED  [ 89%]
test/layouts/test_common.py::test_desktop_notifications[Floating] PASSED [ 89%]
test/layouts/test_common.py::test_desktop_notifications[Matrix] PASSED   [ 89%]
test/layouts/test_common.py::test_desktop_notifications[Max] PASSED      [ 89%]
test/layouts/test_common.py::test_desktop_notifications[MonadTall] PASSED [ 90%]
test/layouts/test_common.py::test_desktop_notifications[MonadWide] PASSED [ 90%]
test/layouts/test_common.py::test_desktop_notifications[RatioTile] PASSED [ 90%]
test/layouts/test_common.py::test_desktop_notifications[Stack] PASSED    [ 90%]
test/layouts/test_common.py::test_desktop_notifications[Tile] PASSED     [ 90%]
test/layouts/test_common.py::test_desktop_notifications[TreeTab] PASSED  [ 91%]
test/layouts/test_common.py::test_desktop_notifications[VerticalTile] PASSED [ 91%]
test/layouts/test_common.py::test_desktop_notifications[Zoomy] PASSED    [ 91%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[Bsp] PASSED [ 91%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[Columns] PASSED [ 92%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[Floating] PASSED [ 92%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[Matrix] PASSED [ 92%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[Max] PASSED [ 92%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[MonadTall] PASSED [ 93%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[MonadWide] PASSED [ 93%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[RatioTile] PASSED [ 93%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[Stack] PASSED [ 93%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[Tile] PASSED [ 93%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[TreeTab] PASSED [ 94%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[VerticalTile] PASSED [ 94%]
test/layouts/test_common.py::test_only_uses_delegated_screen_rect[Zoomy] PASSED [ 94%]
test/layouts/test_common.py::test_cycle_layouts[AllLayouts] PASSED       [ 94%]
test/widgets/test_battery.py::test_text_battery_charging PASSED          [ 95%]
test/widgets/test_battery.py::test_text_battery_discharging PASSED       [ 95%]
test/widgets/test_battery.py::test_text_battery_full PASSED              [ 95%]
test/widgets/test_battery.py::test_text_battery_empty PASSED             [ 95%]
test/widgets/test_battery.py::test_text_battery_unknown PASSED           [ 95%]
test/widgets/test_battery.py::test_text_battery_hidden PASSED            [ 96%]
test/widgets/test_battery.py::test_text_battery_error PASSED             [ 96%]
test/widgets/test_battery.py::test_images_fail PASSED                    [ 96%]
test/widgets/test_battery.py::test_images_good FAILED                    [ 96%]
test/widgets/test_battery.py::test_images_default PASSED                 [ 97%]
test/widgets/test_check_updates.py::test_unknown_distro PASSED           [ 97%]
test/widgets/test_check_updates.py::test_update_available PASSED         [ 97%]
test/widgets/test_check_updates.py::test_no_update_available_without_no_update_string PASSED [ 97%]
test/widgets/test_check_updates.py::test_no_update_available_with_no_update_string_and_color_no_updates PASSED [ 97%]
test/widgets/test_chord.py::test_chord_widget PASSED                     [ 98%]
test/widgets/test_misc.py::test_textbox_color_change[WidgetTestConf] PASSED [ 98%]
test/widgets/test_misc.py::test_thermalsensor_regex_compatibility PASSED [ 98%]
test/widgets/test_volume.py::test_images_fail PASSED                     [ 98%]
test/widgets/test_volume.py::test_images_good FAILED                     [ 99%]
test/widgets/test_volume.py::test_emoji PASSED                           [ 99%]
test/widgets/test_volume.py::test_text PASSED                            [ 99%]
test/widgets/test_widgetbox.py::test_widgetbox_widget[BareConfig] PASSED [ 99%]
test/widgets/test_window_count.py::test_window_count PASSED              [100%]

=================================== FAILURES ===================================
__ test_get_cairo_surface[/build/source/test/data/svg/audio-volume-muted.svg] __

path_n_bytes_image = ('/build/source/test/data/svg/audio-volume-muted.svg', b'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">\...508 3.508 -3.508 -1.492 -1.492 -3.508 3.508 z" style="fill:#ececec;opacity:0.4;fill-opacity:1;color:#000"/>\n</svg>\n')

    def test_get_cairo_surface(path_n_bytes_image):
        path, bytes_image = path_n_bytes_image
>       surf_info = images.get_cairo_surface(bytes_image)

test/test_images.py:51:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
libqtile/images.py:59: in get_cairo_surface
    return _decode_to_image_surface(bytes_img, width, height)
libqtile/images.py:40: in _decode_to_image_surface
    surf, fmt = cairocffi.pixbuf.decode_to_image_surface(bytes_img, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:129: in decode_to_image_surface
    pixbuf, format_name = decode_to_pixbuf(image_data, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:100: in decode_to_pixbuf
    handle_g_error(error, gdk_pixbuf.gdk_pixbuf_loader_close(loader, error))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

error = <cdata 'GError *' 0x5157b0>, return_value = 0

    def handle_g_error(error, return_value):
        """Convert a :c:type:`GError**` to a Python :exception:`ImageLoadingError`,
        and raise it.

        """
        error = error[0]
        assert bool(return_value) == (error == ffi.NULL)
        if error != ffi.NULL:
            if error.message != ffi.NULL:
                message = ('Pixbuf error: ' +
                           ffi.string(error.message).decode('utf8', 'replace'))
            else:  # pragma: no cover
                message = 'Pixbuf error'
            glib.g_error_free(error)
>           raise ImageLoadingError(message)
E           cairocffi.pixbuf.ImageLoadingError: Pixbuf error: Unrecognized image file format

/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:64: ImageLoadingError
____ TestImg.test_init[/build/source/test/data/svg/audio-volume-muted.svg] _____

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43d13a0>

    @property
    def surface(self):
        try:
>           return self._surface
E           AttributeError: 'Img' object has no attribute '_surface'

libqtile/images.py:259: AttributeError

During handling of the above exception, another exception occurred:

self = <libqtile.images._PixelSize object at 0x7ffff4b78e20>
obj = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43d13a0>
cls = <class 'libqtile.images.Img'>

    def __get__(self, obj, cls):
        if obj is None:
            return self
        _getattr = getattr
        try:
>           return _getattr(obj, self.under_name)
E           AttributeError: 'Img' object has no attribute '_width'

libqtile/images.py:112: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43d13a0>

    @property
    def default_size(self):
        try:
>           return self._default_size
E           AttributeError: 'Img' object has no attribute '_default_size'

libqtile/images.py:198: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43d13a0>

    @property
    def default_surface(self):
        try:
>           return self._default_surface
E           AttributeError: 'Img' object has no attribute '_default_surface'

libqtile/images.py:189: AttributeError

During handling of the above exception, another exception occurred:

self = <test.test_images.TestImg object at 0x7ffff43d1370>
path_n_bytes_image = ('/build/source/test/data/svg/audio-volume-muted.svg', b'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">\...508 3.508 -3.508 -1.492 -1.492 -3.508 3.508 z" style="fill:#ececec;opacity:0.4;fill-opacity:1;color:#000"/>\n</svg>\n')

    def test_init(self, path_n_bytes_image):
        path, bytes_image = path_n_bytes_image
        img = images.Img(bytes_image)
>       assert isinstance(img.surface, cairocffi.ImageSurface)

test/test_images.py:71:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
libqtile/images.py:261: in surface
    surf, fmt = get_cairo_surface(self.bytes_img, self.width, self.height)
libqtile/images.py:114: in __get__
    return self.get_default(obj)
libqtile/images.py:138: in get_default
    size = obj.default_size
libqtile/images.py:200: in default_size
    surf = self.default_surface
libqtile/images.py:191: in default_surface
    surf, fmt = get_cairo_surface(self.bytes_img)
libqtile/images.py:59: in get_cairo_surface
    return _decode_to_image_surface(bytes_img, width, height)
libqtile/images.py:40: in _decode_to_image_surface
    surf, fmt = cairocffi.pixbuf.decode_to_image_surface(bytes_img, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:129: in decode_to_image_surface
    pixbuf, format_name = decode_to_pixbuf(image_data, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:100: in decode_to_pixbuf
    handle_g_error(error, gdk_pixbuf.gdk_pixbuf_loader_close(loader, error))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

error = <cdata 'GError *' 0x7c03c0>, return_value = 0

    def handle_g_error(error, return_value):
        """Convert a :c:type:`GError**` to a Python :exception:`ImageLoadingError`,
        and raise it.

        """
        error = error[0]
        assert bool(return_value) == (error == ffi.NULL)
        if error != ffi.NULL:
            if error.message != ffi.NULL:
                message = ('Pixbuf error: ' +
                           ffi.string(error.message).decode('utf8', 'replace'))
            else:  # pragma: no cover
                message = 'Pixbuf error'
            glib.g_error_free(error)
>           raise ImageLoadingError(message)
E           cairocffi.pixbuf.ImageLoadingError: Pixbuf error: Unrecognized image file format

/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:64: ImageLoadingError
__ TestImg.test_from_path[/build/source/test/data/svg/audio-volume-muted.svg] __

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff438e040>

    @property
    def surface(self):
        try:
>           return self._surface
E           AttributeError: 'Img' object has no attribute '_surface'

libqtile/images.py:259: AttributeError

During handling of the above exception, another exception occurred:

self = <libqtile.images._PixelSize object at 0x7ffff4b78e20>
obj = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff438e040>
cls = <class 'libqtile.images.Img'>

    def __get__(self, obj, cls):
        if obj is None:
            return self
        _getattr = getattr
        try:
>           return _getattr(obj, self.under_name)
E           AttributeError: 'Img' object has no attribute '_width'

libqtile/images.py:112: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff438e040>

    @property
    def default_size(self):
        try:
>           return self._default_size
E           AttributeError: 'Img' object has no attribute '_default_size'

libqtile/images.py:198: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff438e040>

    @property
    def default_surface(self):
        try:
>           return self._default_surface
E           AttributeError: 'Img' object has no attribute '_default_surface'

libqtile/images.py:189: AttributeError

During handling of the above exception, another exception occurred:

self = <test.test_images.TestImg object at 0x7ffff438e250>
path_n_bytes_image = ('/build/source/test/data/svg/audio-volume-muted.svg', b'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">\...508 3.508 -3.508 -1.492 -1.492 -3.508 3.508 z" style="fill:#ececec;opacity:0.4;fill-opacity:1;color:#000"/>\n</svg>\n')

    def test_from_path(self, path_n_bytes_image):
        path, bytes_image = path_n_bytes_image
        img = images.Img(bytes_image)
>       assert isinstance(img.surface, cairocffi.ImageSurface)

test/test_images.py:78:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
libqtile/images.py:261: in surface
    surf, fmt = get_cairo_surface(self.bytes_img, self.width, self.height)
libqtile/images.py:114: in __get__
    return self.get_default(obj)
libqtile/images.py:138: in get_default
    size = obj.default_size
libqtile/images.py:200: in default_size
    surf = self.default_surface
libqtile/images.py:191: in default_surface
    surf, fmt = get_cairo_surface(self.bytes_img)
libqtile/images.py:59: in get_cairo_surface
    return _decode_to_image_surface(bytes_img, width, height)
libqtile/images.py:40: in _decode_to_image_surface
    surf, fmt = cairocffi.pixbuf.decode_to_image_surface(bytes_img, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:129: in decode_to_image_surface
    pixbuf, format_name = decode_to_pixbuf(image_data, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:100: in decode_to_pixbuf
    handle_g_error(error, gdk_pixbuf.gdk_pixbuf_loader_close(loader, error))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

error = <cdata 'GError *' 0x82b160>, return_value = 0

    def handle_g_error(error, return_value):
        """Convert a :c:type:`GError**` to a Python :exception:`ImageLoadingError`,
        and raise it.

        """
        error = error[0]
        assert bool(return_value) == (error == ffi.NULL)
        if error != ffi.NULL:
            if error.message != ffi.NULL:
                message = ('Pixbuf error: ' +
                           ffi.string(error.message).decode('utf8', 'replace'))
            else:  # pragma: no cover
                message = 'Pixbuf error'
            glib.g_error_free(error)
>           raise ImageLoadingError(message)
E           cairocffi.pixbuf.ImageLoadingError: Pixbuf error: Unrecognized image file format

/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:64: ImageLoadingError
___ TestImg.test_pattern[/build/source/test/data/svg/audio-volume-muted.svg] ___

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43b4ca0>

    @property
    def pattern(self):
        try:
>           return self._pattern
E           AttributeError: 'Img' object has no attribute '_pattern'

libqtile/images.py:275: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43b4ca0>

    @property
    def surface(self):
        try:
>           return self._surface
E           AttributeError: 'Img' object has no attribute '_surface'

libqtile/images.py:259: AttributeError

During handling of the above exception, another exception occurred:

self = <libqtile.images._PixelSize object at 0x7ffff4b78e20>
obj = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43b4ca0>
cls = <class 'libqtile.images.Img'>

    def __get__(self, obj, cls):
        if obj is None:
            return self
        _getattr = getattr
        try:
>           return _getattr(obj, self.under_name)
E           AttributeError: 'Img' object has no attribute '_width'

libqtile/images.py:112: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43b4ca0>

    @property
    def default_size(self):
        try:
>           return self._default_size
E           AttributeError: 'Img' object has no attribute '_default_size'

libqtile/images.py:198: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43b4ca0>

    @property
    def default_surface(self):
        try:
>           return self._default_surface
E           AttributeError: 'Img' object has no attribute '_default_surface'

libqtile/images.py:189: AttributeError

During handling of the above exception, another exception occurred:

self = <test.test_images.TestImg object at 0x7ffff43b4b80>
path_n_bytes_image = ('/build/source/test/data/svg/audio-volume-muted.svg', b'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">\...508 3.508 -3.508 -1.492 -1.492 -3.508 3.508 z" style="fill:#ececec;opacity:0.4;fill-opacity:1;color:#000"/>\n</svg>\n')

    def test_pattern(self, path_n_bytes_image):
        path, bytes_image = path_n_bytes_image
        img = images.Img(bytes_image)
>       assert isinstance(img.pattern, cairocffi.SurfacePattern)

test/test_images.py:122:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
libqtile/images.py:277: in pattern
    pat = get_cairo_pattern(self.surface, self.width, self.height, self.theta)
libqtile/images.py:261: in surface
    surf, fmt = get_cairo_surface(self.bytes_img, self.width, self.height)
libqtile/images.py:114: in __get__
    return self.get_default(obj)
libqtile/images.py:138: in get_default
    size = obj.default_size
libqtile/images.py:200: in default_size
    surf = self.default_surface
libqtile/images.py:191: in default_surface
    surf, fmt = get_cairo_surface(self.bytes_img)
libqtile/images.py:59: in get_cairo_surface
    return _decode_to_image_surface(bytes_img, width, height)
libqtile/images.py:40: in _decode_to_image_surface
    surf, fmt = cairocffi.pixbuf.decode_to_image_surface(bytes_img, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:129: in decode_to_image_surface
    pixbuf, format_name = decode_to_pixbuf(image_data, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:100: in decode_to_pixbuf
    handle_g_error(error, gdk_pixbuf.gdk_pixbuf_loader_close(loader, error))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

error = <cdata 'GError *' 0x82b1c0>, return_value = 0

    def handle_g_error(error, return_value):
        """Convert a :c:type:`GError**` to a Python :exception:`ImageLoadingError`,
        and raise it.

        """
        error = error[0]
        assert bool(return_value) == (error == ffi.NULL)
        if error != ffi.NULL:
            if error.message != ffi.NULL:
                message = ('Pixbuf error: ' +
                           ffi.string(error.message).decode('utf8', 'replace'))
            else:  # pragma: no cover
                message = 'Pixbuf error'
            glib.g_error_free(error)
>           raise ImageLoadingError(message)
E           cairocffi.pixbuf.ImageLoadingError: Pixbuf error: Unrecognized image file format

/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:64: ImageLoadingError
_ TestImg.test_pattern_rotate[/build/source/test/data/svg/audio-volume-muted.svg] _

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43ec370>

    @property
    def pattern(self):
        try:
>           return self._pattern
E           AttributeError: 'Img' object has no attribute '_pattern'

libqtile/images.py:275: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43ec370>

    @property
    def surface(self):
        try:
>           return self._surface
E           AttributeError: 'Img' object has no attribute '_surface'

libqtile/images.py:259: AttributeError

During handling of the above exception, another exception occurred:

self = <libqtile.images._PixelSize object at 0x7ffff4b78e20>
obj = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43ec370>
cls = <class 'libqtile.images.Img'>

    def __get__(self, obj, cls):
        if obj is None:
            return self
        _getattr = getattr
        try:
>           return _getattr(obj, self.under_name)
E           AttributeError: 'Img' object has no attribute '_width'

libqtile/images.py:112: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43ec370>

    @property
    def default_size(self):
        try:
>           return self._default_size
E           AttributeError: 'Img' object has no attribute '_default_size'

libqtile/images.py:198: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff43ec370>

    @property
    def default_surface(self):
        try:
>           return self._default_surface
E           AttributeError: 'Img' object has no attribute '_default_surface'

libqtile/images.py:189: AttributeError

During handling of the above exception, another exception occurred:

self = <test.test_images.TestImg object at 0x7ffff43ecca0>
path_n_bytes_image = ('/build/source/test/data/svg/audio-volume-muted.svg', b'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">\...508 3.508 -3.508 -1.492 -1.492 -3.508 3.508 z" style="fill:#ececec;opacity:0.4;fill-opacity:1;color:#000"/>\n</svg>\n')

    def test_pattern_rotate(self, path_n_bytes_image):
        path, bytes_image = path_n_bytes_image
        img = images.Img(bytes_image)
        img.theta = 90.0
        assert img.theta == 90.0
>       t_matrix = img.pattern.get_matrix().as_tuple()

test/test_images.py:142:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
libqtile/images.py:277: in pattern
    pat = get_cairo_pattern(self.surface, self.width, self.height, self.theta)
libqtile/images.py:261: in surface
    surf, fmt = get_cairo_surface(self.bytes_img, self.width, self.height)
libqtile/images.py:114: in __get__
    return self.get_default(obj)
libqtile/images.py:138: in get_default
    size = obj.default_size
libqtile/images.py:200: in default_size
    surf = self.default_surface
libqtile/images.py:191: in default_surface
    surf, fmt = get_cairo_surface(self.bytes_img)
libqtile/images.py:59: in get_cairo_surface
    return _decode_to_image_surface(bytes_img, width, height)
libqtile/images.py:40: in _decode_to_image_surface
    surf, fmt = cairocffi.pixbuf.decode_to_image_surface(bytes_img, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:129: in decode_to_image_surface
    pixbuf, format_name = decode_to_pixbuf(image_data, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:100: in decode_to_pixbuf
    handle_g_error(error, gdk_pixbuf.gdk_pixbuf_loader_close(loader, error))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

error = <cdata 'GError *' 0x82b3b0>, return_value = 0

    def handle_g_error(error, return_value):
        """Convert a :c:type:`GError**` to a Python :exception:`ImageLoadingError`,
        and raise it.

        """
        error = error[0]
        assert bool(return_value) == (error == ffi.NULL)
        if error != ffi.NULL:
            if error.message != ffi.NULL:
                message = ('Pixbuf error: ' +
                           ffi.string(error.message).decode('utf8', 'replace'))
            else:  # pragma: no cover
                message = 'Pixbuf error'
            glib.g_error_free(error)
>           raise ImageLoadingError(message)
E           cairocffi.pixbuf.ImageLoadingError: Pixbuf error: Unrecognized image file format

/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:64: ImageLoadingError
__________________ test_default_float[xephyr0-ManagerConfig] ___________________

manager = <test.conftest.TestManager object at 0x7ffff47f9c10>

    @manager_config
    @no_xinerama
    def test_default_float(manager):
        # change to 2 col stack
        manager.c.next_layout()
        assert len(manager.c.layout.info()["stacks"]) == 2
        manager.test_xclock()

        assert manager.c.group.info()['focus'] == 'xclock'
        assert manager.c.window.info()['width'] == 164
        assert manager.c.window.info()['height'] == 164
        assert manager.c.window.info()['x'] == 318
        assert manager.c.window.info()['y'] == 208
        assert manager.c.window.info()['floating'] is True

        manager.c.window.move_floating(10, 20)
        assert manager.c.window.info()['width'] == 164
        assert manager.c.window.info()['height'] == 164
        assert manager.c.window.info()['x'] == 328
        assert manager.c.window.info()['y'] == 228
        assert manager.c.window.info()['floating'] is True

        manager.c.window.set_position_floating(10, 20)
        assert manager.c.window.info()['width'] == 164
        assert manager.c.window.info()['height'] == 164
        assert manager.c.window.info()['x'] == 10
        assert manager.c.window.info()['y'] == 20
        assert manager.c.window.info()['floating'] is True

        w = None
        conn = xcbq.Connection(manager.display)

        def size_hints():
            nonlocal w
            w = conn.create_window(5, 5, 10, 10)

            # set the size hints
            hints = [0] * 18
            hints[0] = xcbq.NormalHintsFlags["PMinSize"] | xcbq.NormalHintsFlags["PMaxSize"]
            hints[5] = hints[6] = hints[7] = hints[8] = 10
            w.set_property("WM_NORMAL_HINTS", hints, type="WM_SIZE_HINTS", format=32)
            w.map()
            conn.conn.flush()

        try:
>           manager.create_window(size_hints)

test/test_manager.py:620:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368824.4428728, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:13:39,280 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
---------------------------- Captured stderr setup -----------------------------
Fontconfig error: Cannot load default config file
----------------------------- Captured stdout call -----------------------------
lol pythonpath : {pythonpath}
2021-05-18 20:13:39,393 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,394 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,394 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,394 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
2021-05-18 20:13:39,446 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,446 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,446 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,446 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,447 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,447 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: EnterNotify
2021-05-18 20:13:39,447 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,447 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,447 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,447 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,447 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,448 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:39,448 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
----------------------------- Captured stderr call -----------------------------
Fontconfig error: Cannot load default config file
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:13:46,942 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
2021-05-18 20:13:46,948 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:13:48,047 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
______________________ test_user_position[ManagerConfig] _______________________

manager = <test.conftest.TestManager object at 0x7ffff4406e80>

    @manager_config
    def test_user_position(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def user_position_window():
            nonlocal w
            w = conn.create_window(5, 5, 10, 10)
            # manager config automatically floats xclock
            w.set_property("WM_CLASS", "xclock", type="STRING", format=8)
            # set the user specified position flag
            hints = [0] * 18
            hints[0] = xcbq.NormalHintsFlags["USPosition"]
            w.set_property("WM_NORMAL_HINTS", hints, type="WM_SIZE_HINTS", format=32)
            w.map()
            conn.conn.flush()
        try:
>           manager.create_window(user_position_window)

test/test_manager.py:1198:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368937.0049944, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:15:31,947 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
---------------------------- Captured stderr setup -----------------------------
Fontconfig error: Cannot load default config file
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:15:32,010 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:32,010 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:32,010 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:15:39,503 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
______________________ test_only_one_focus[ManagerConfig] ______________________

manager = <test.conftest.TestManager object at 0x7ffff47f9070>

    @manager_config
    def test_only_one_focus(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def both_wm_take_focus_and_input_hint():
            nonlocal w
            w = conn.create_window(5, 5, 10, 10)
            w.set_attribute(eventmask=xcffib.xproto.EventMask.FocusChange)
            # manager config automatically floats xclock
            w.set_property("WM_CLASS", "xclock", type="STRING", format=8)

            # set both the input hit
            hints = [0] * 14
            hints[0] = xcbq.HintsFlags["InputHint"]
            hints[1] = 1  # set hints to 1, i.e. we want them
            w.set_property("WM_HINTS", hints, type="WM_HINTS", format=32)

            # and add the WM_PROTOCOLS protocol WM_TAKE_FOCUS
            conn.conn.core.ChangePropertyChecked(
                xcffib.xproto.PropMode.Append,
                w.wid,
                conn.atoms["WM_PROTOCOLS"],
                conn.atoms["ATOM"],
                32,
                1,
                [conn.atoms["WM_TAKE_FOCUS"]],
            ).check()

            w.map()
            conn.conn.flush()
        try:
>           manager.create_window(both_wm_take_focus_and_input_hint)

test/test_manager.py:1258:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368944.7553265, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:15:39,691 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
---------------------------- Captured stderr setup -----------------------------
Fontconfig error: Cannot load default config file
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:15:39,761 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:39,761 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:39,761 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:39,761 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:39,762 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:15:47,253 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
_________________ test_only_wm_protocols_focus[ManagerConfig] __________________

manager = <test.conftest.TestManager object at 0x7ffff4483cd0>

    @manager_config
    def test_only_wm_protocols_focus(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def only_wm_protocols_focus():
            nonlocal w
            w = conn.create_window(5, 5, 10, 10)
            w.set_attribute(eventmask=xcffib.xproto.EventMask.FocusChange)
            # manager config automatically floats xclock
            w.set_property("WM_CLASS", "xclock", type="STRING", format=8)

            hints = [0] * 14
            hints[0] = xcbq.HintsFlags["InputHint"]
            hints[1] = 0  # set hints to 0, i.e. we don't want them
            w.set_property("WM_HINTS", hints, type="WM_HINTS", format=32)

            # add the WM_PROTOCOLS protocol WM_TAKE_FOCUS
            conn.conn.core.ChangePropertyChecked(
                xcffib.xproto.PropMode.Append,
                w.wid,
                conn.atoms["WM_PROTOCOLS"],
                conn.atoms["ATOM"],
                32,
                1,
                [conn.atoms["WM_TAKE_FOCUS"]],
            ).check()

            w.map()
            conn.conn.flush()
        try:
>           manager.create_window(only_wm_protocols_focus)

test/test_manager.py:1299:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368952.478067, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:15:47,386 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
---------------------------- Captured stderr setup -----------------------------
Fontconfig error: Cannot load default config file
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:15:47,508 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:47,509 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:47,509 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:47,509 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:47,510 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:15:54,975 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
__________________ test_only_input_hint_focus[ManagerConfig] ___________________

manager = <test.conftest.TestManager object at 0x7ffff4d944c0>

    @manager_config
    def test_only_input_hint_focus(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def only_input_hint():
            nonlocal w
            w = conn.create_window(5, 5, 10, 10)
            w.set_attribute(eventmask=xcffib.xproto.EventMask.FocusChange)
            # manager config automatically floats xclock
            w.set_property("WM_CLASS", "xclock", type="STRING", format=8)

            # set the input hint
            hints = [0] * 14
            hints[0] = xcbq.HintsFlags["InputHint"]
            hints[1] = 1  # set hints to 1, i.e. we want them
            w.set_property("WM_HINTS", hints, type="WM_HINTS", format=32)

            w.map()
            conn.conn.flush()
        try:
>           manager.create_window(only_input_hint)

test/test_manager.py:1330:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368960.1872015, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:15:55,120 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
---------------------------- Captured stderr setup -----------------------------
Fontconfig error: Cannot load default config file
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:15:55,193 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:55,193 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:55,194 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:55,194 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:15:55,194 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:16:02,685 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
_________________________ test_no_focus[ManagerConfig] _________________________

manager = <test.conftest.TestManager object at 0x7ffff4e503a0>

    @manager_config
    def test_no_focus(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def no_focus():
            nonlocal w
            w = conn.create_window(5, 5, 10, 10)
            w.set_attribute(eventmask=xcffib.xproto.EventMask.FocusChange)
            # manager config automatically floats xclock
            w.set_property("WM_CLASS", "xclock", type="STRING", format=8)

            hints = [0] * 14
            hints[0] = xcbq.HintsFlags["InputHint"]
            w.set_property("WM_HINTS", hints, type="WM_HINTS", format=32)
            w.map()
            conn.conn.flush()
        try:
>           manager.create_window(no_focus)

test/test_manager.py:1358:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368967.861471, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:16:02,786 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
---------------------------- Captured stderr setup -----------------------------
Fontconfig error: Cannot load default config file
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:16:02,866 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:02,866 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:02,867 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:02,867 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:02,867 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:16:10,358 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
_________________ test_hints_setting_unsetting[ManagerConfig] __________________

manager = <test.conftest.TestManager object at 0x7ffff47b0790>

    @manager_config
    def test_hints_setting_unsetting(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def no_input_hint():
            nonlocal w
            w = conn.create_window(5, 5, 10, 10)
            w.map()
            conn.conn.flush()

        try:
>           manager.create_window(no_input_hint)

test/test_manager.py:1380:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368975.6025515, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:16:10,498 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
---------------------------- Captured stderr setup -----------------------------
Fontconfig error: Cannot load default config file
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:16:10,610 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:10,610 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:10,610 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:10,611 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:10,611 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:10,611 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
2021-05-18 20:16:10,611 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:10,612 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:16:18,100 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
2021-05-18 20:16:18,102 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: EnterNotify
______________________ test_strut_handling[ManagerConfig] ______________________

manager = <test.conftest.TestManager object at 0x7ffff4e8c7c0>

    @manager_config
    def test_strut_handling(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def has_struts():
            nonlocal w
            w = conn.create_window(0, 0, 10, 10)
            w.set_property("_NET_WM_STRUT", [0, 0, 0, 10])
            w.map()
            conn.conn.flush()

        def test_initial_state():
            assert manager.c.window.info()['width'] == 798
            assert manager.c.window.info()['height'] == 578
            assert manager.c.window.info()['x'] == 0
            assert manager.c.window.info()['y'] == 0
            bar_id = manager.c.bar["bottom"].info()["window"]
            bar = manager.c.window[bar_id].info()
            assert bar["height"] == 20
            assert bar["y"] == 580

        manager.test_xcalc()
        test_initial_state()

        try:
>           manager.create_window(has_struts)

test/test_manager.py:1441:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368983.326798, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:16:18,202 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
---------------------------- Captured stderr setup -----------------------------
Fontconfig error: Cannot load default config file
----------------------------- Captured stdout call -----------------------------
lol pythonpath : {pythonpath}
2021-05-18 20:16:18,299 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,300 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,300 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,300 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
2021-05-18 20:16:18,300 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,300 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,332 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,332 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,332 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,333 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,333 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,333 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:18,333 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
----------------------------- Captured stderr call -----------------------------
Warning: Cannot convert string "calculator" to type Pixmap
Warning: Cannot convert string "8x13" to type FontStruct
Warning: Cannot convert string "-adobe-symbol-*-*-*-*-*-120-*-*-*-*-*-*" to type FontStruct
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:16:25,826 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
2021-05-18 20:16:25,865 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: EnterNotify
2021-05-18 20:16:25,867 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:25,868 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
2021-05-18 20:16:25,869 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:25,870 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
_________________________ test_qtile_cmd[ServerConfig] _________________________

manager = <test.conftest.TestManager object at 0x7ffff4bc44f0>

    @server_config
    def test_qtile_cmd(manager):

        manager.test_window("foo")
        wid = manager.c.window.info()["id"]

        for obj in ["window", "group", "screen"]:
>           assert run_qtile_cmd('-s {} -o {} -f info'.format(manager.sockfile, obj))

test/test_qtile_cmd.py:87:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/test_qtile_cmd.py:75: in run_qtile_cmd
    pipe = subprocess.Popen(argv, stdout=subprocess.PIPE)
/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9/lib/python3.8/subprocess.py:858: in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <subprocess.Popen object at 0x7ffff4bc4820>
args = ['/build/source/test/../bin/qtile', 'cmd-obj', '-s', '/build/tmp766tg98a', '-o', 'window', ...]
executable = b'/build/source/test/../bin/qtile', preexec_fn = None
close_fds = True, pass_fds = (), cwd = None, env = None, startupinfo = None
creationflags = 0, shell = False, p2cread = -1, p2cwrite = -1, c2pread = 19
c2pwrite = 24, errread = -1, errwrite = -1, restore_signals = True
start_new_session = False

    def _execute_child(self, args, executable, preexec_fn, close_fds,
                       pass_fds, cwd, env,
                       startupinfo, creationflags, shell,
                       p2cread, p2cwrite,
                       c2pread, c2pwrite,
                       errread, errwrite,
                       restore_signals, start_new_session):
        """Execute program (POSIX version)"""

        if isinstance(args, (str, bytes)):
            args = [args]
        elif isinstance(args, os.PathLike):
            if shell:
                raise TypeError('path-like args is not allowed when '
                                'shell is true')
            args = [args]
        else:
            args = list(args)

        if shell:
            # On Android the default shell is at '/system/bin/sh'.
            unix_shell = ('/system/bin/sh' if
                      hasattr(sys, 'getandroidapilevel') else '/nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/sh')
            args = [unix_shell, "-c"] + args
            if executable:
                args[0] = executable

        if executable is None:
            executable = args[0]

        sys.audit("subprocess.Popen", executable, args, cwd, env)

        if (_USE_POSIX_SPAWN
                and os.path.dirname(executable)
                and preexec_fn is None
                and not close_fds
                and not pass_fds
                and cwd is None
                and (p2cread == -1 or p2cread > 2)
                and (c2pwrite == -1 or c2pwrite > 2)
                and (errwrite == -1 or errwrite > 2)
                and not start_new_session):
            self._posix_spawn(args, executable, env, restore_signals,
                              p2cread, p2cwrite,
                              c2pread, c2pwrite,
                              errread, errwrite)
            return

        orig_executable = executable

        # For transferring possible exec failure from child to parent.
        # Data format: "exception name:hex errno:description"
        # Pickle is not used; it is complex and involves memory allocation.
        errpipe_read, errpipe_write = os.pipe()
        # errpipe_write must not be in the standard io 0, 1, or 2 fd range.
        low_fds_to_close = []
        while errpipe_write < 3:
            low_fds_to_close.append(errpipe_write)
            errpipe_write = os.dup(errpipe_write)
        for low_fd in low_fds_to_close:
            os.close(low_fd)
        try:
            try:
                # We must avoid complex work that could involve
                # malloc or free in the child process to avoid
                # potential deadlocks, thus we do all this here.
                # and pass it to fork_exec()

                if env is not None:
                    env_list = []
                    for k, v in env.items():
                        k = os.fsencode(k)
                        if b'=' in k:
                            raise ValueError("illegal environment variable name")
                        env_list.append(k + b'=' + os.fsencode(v))
                else:
                    env_list = None  # Use execv instead of execve.
                executable = os.fsencode(executable)
                if os.path.dirname(executable):
                    executable_list = (executable,)
                else:
                    # This matches the behavior of os._execvpe().
                    executable_list = tuple(
                        os.path.join(os.fsencode(dir), executable)
                        for dir in os.get_exec_path(env))
                fds_to_keep = set(pass_fds)
                fds_to_keep.add(errpipe_write)
                self.pid = _posixsubprocess.fork_exec(
                        args, executable_list,
                        close_fds, tuple(sorted(map(int, fds_to_keep))),
                        cwd, env_list,
                        p2cread, p2cwrite, c2pread, c2pwrite,
                        errread, errwrite,
                        errpipe_read, errpipe_write,
                        restore_signals, start_new_session, preexec_fn)
                self._child_created = True
            finally:
                # be sure the FD is closed no matter what
                os.close(errpipe_write)

            self._close_pipe_fds(p2cread, p2cwrite,
                                 c2pread, c2pwrite,
                                 errread, errwrite)

            # Wait for exec to fail or succeed; possibly raising an
            # exception (limited in size)
            errpipe_data = bytearray()
            while True:
                part = os.read(errpipe_read, 50000)
                errpipe_data += part
                if not part or len(errpipe_data) > 50000:
                    break
        finally:
            # be sure the FD is closed no matter what
            os.close(errpipe_read)

        if errpipe_data:
            try:
                pid, sts = os.waitpid(self.pid, 0)
                if pid == self.pid:
                    self._handle_exitstatus(sts)
                else:
                    self.returncode = sys.maxsize
            except ChildProcessError:
                pass

            try:
                exception_name, hex_errno, err_msg = (
                        errpipe_data.split(b':', 2))
                # The encoding here should match the encoding
                # written in by the subprocess implementations
                # like _posixsubprocess
                err_msg = err_msg.decode()
            except ValueError:
                exception_name = b'SubprocessError'
                hex_errno = b'0'
                err_msg = 'Bad exception data from child: {!r}'.format(
                              bytes(errpipe_data))
            child_exception_type = getattr(
                    builtins, exception_name.decode('ascii'),
                    SubprocessError)
            if issubclass(child_exception_type, OSError) and hex_errno:
                errno_num = int(hex_errno, 16)
                child_exec_never_called = (err_msg == "noexec")
                if child_exec_never_called:
                    err_msg = ""
                    # The error must be from chdir(cwd).
                    err_filename = cwd
                else:
                    err_filename = orig_executable
                if errno_num != 0:
                    err_msg = os.strerror(errno_num)
>               raise child_exception_type(errno_num, err_msg, err_filename)
E               FileNotFoundError: [Errno 2] No such file or directory: '/build/source/test/../bin/qtile'

/nix/store/hq6mrm0pc6xn6j8y6lm4qcgg9rwmqd8q-python3-3.8.9/lib/python3.8/subprocess.py:1704: FileNotFoundError
---------------------------- Captured stdout setup -----------------------------
2021-05-18 20:16:29,779 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:29,780 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
----------------------------- Captured stdout call -----------------------------
lol pythonpath : {pythonpath}
2021-05-18 20:16:30,113 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:30,113 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:30,113 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:30,113 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:30,113 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
________________________ test_min_size_hint[BareConfig] ________________________

manager = <test.conftest.TestManager object at 0x7ffff4deca00>

    @bare_config
    def test_min_size_hint(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def size_hints():
            nonlocal w
            w = conn.create_window(0, 0, 100, 100)

            # set the size hints
            hints = [0] * 18
            hints[0] = xcbq.NormalHintsFlags["PMinSize"]
            hints[5] = hints[6] = 100
            w.set_property("WM_NORMAL_HINTS", hints, type="WM_SIZE_HINTS", format=32)
            w.map()
            conn.conn.flush()

        try:
>           manager.create_window(size_hints)

test/test_window.py:69:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621368997.2869198, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:16:32,316 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:32,317 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:32,318 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:32,318 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:32,319 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:32,320 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:16:39,786 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
2021-05-18 20:16:39,790 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: EnterNotify
____________________ test_min_size_hint_no_flag[BareConfig] ____________________

manager = <test.conftest.TestManager object at 0x7ffff4bc71f0>

    @bare_config
    def test_min_size_hint_no_flag(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def size_hints():
            nonlocal w
            w = conn.create_window(0, 0, 100, 100)

            # set the size hints
            hints = [0] * 18
            hints[5] = hints[6] = 100
            w.set_property("WM_NORMAL_HINTS", hints, type="WM_SIZE_HINTS", format=32)
            w.map()
            conn.conn.flush()

        try:
>           manager.create_window(size_hints)

test/test_window.py:104:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621369005.0088358, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:16:40,017 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:40,018 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:40,018 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:40,018 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:40,018 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:40,018 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:16:47,507 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
2021-05-18 20:16:47,511 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: EnterNotify
________________________ test_max_size_hint[BareConfig] ________________________

manager = <test.conftest.TestManager object at 0x7ffff43b4100>

    @bare_config
    def test_max_size_hint(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def size_hints():
            nonlocal w
            w = conn.create_window(0, 0, 100, 100)

            # set the size hints
            hints = [0] * 18
            hints[0] = xcbq.NormalHintsFlags["PMaxSize"]
            hints[7] = hints[8] = 100
            w.set_property("WM_NORMAL_HINTS", hints, type="WM_SIZE_HINTS", format=32)
            w.map()
            conn.conn.flush()

        try:
>           manager.create_window(size_hints)

test/test_window.py:140:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621369012.7100935, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:16:47,715 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:47,716 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:47,716 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:47,716 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:47,716 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:47,716 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:16:55,209 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
2021-05-18 20:16:55,212 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: EnterNotify
____________________ test_max_size_hint_no_flag[BareConfig] ____________________

manager = <test.conftest.TestManager object at 0x7ffff4df3f40>

    @bare_config
    def test_max_size_hint_no_flag(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def size_hints():
            nonlocal w
            w = conn.create_window(0, 0, 100, 100)

            # set the size hints
            hints = [0] * 18
            hints[7] = hints[8] = 100
            w.set_property("WM_NORMAL_HINTS", hints, type="WM_SIZE_HINTS", format=32)
            w.map()
            conn.conn.flush()

        try:
>           manager.create_window(size_hints)

test/test_window.py:175:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621369020.399356, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:16:55,405 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:55,405 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:55,406 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:55,406 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:55,406 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:16:55,406 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: LeaveNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:17:02,897 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
2021-05-18 20:17:02,902 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: EnterNotify
_______________________ test_both_size_hints[BareConfig] _______________________

manager = <test.conftest.TestManager object at 0x7ffff47b01f0>

    @bare_config
    def test_both_size_hints(manager):
        w = None
        conn = xcbq.Connection(manager.display)

        def size_hints():
            nonlocal w
            w = conn.create_window(0, 0, 100, 100)

            # set the size hints
            hints = [0] * 18
            hints[0] = xcbq.NormalHintsFlags["PMinSize"] | xcbq.NormalHintsFlags["PMaxSize"]
            hints[5] = hints[6] = hints[7] = hints[8] = 100
            w.set_property("WM_NORMAL_HINTS", hints, type="WM_SIZE_HINTS", format=32)
            w.map()
            conn.conn.flush()

        try:
>           manager.create_window(size_hints)

test/test_window.py:211:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/conftest.py:371: in create_window
    return success()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (), kwargs = {}, tmax = 1621369028.083468, dt = 3.8443359375000004
ignore_exceptions = (<class 'RuntimeError'>,)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        tmax = time.time() + self.tmax
        dt = self.dt
        ignore_exceptions = self.ignore_exceptions

        while time.time() <= tmax:
            try:
                return fn(*args, **kwargs)
            except ignore_exceptions:
                pass
            except AssertionError:
                break
            time.sleep(dt)
            dt *= 1.5
        if self.return_on_fail:
            return False
        else:
>           raise AssertionError(self.fail_msg)
E           AssertionError: Window never appeared...

test/conftest.py:92: AssertionError
----------------------------- Captured stdout call -----------------------------
2021-05-18 20:17:03,088 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:17:03,088 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:17:03,088 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:17:03,088 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
2021-05-18 20:17:03,088 INFO libqtile core.py:_get_target_chain():L348 Unhandled event: ConfigureNotify
--------------------------- Captured stdout teardown ---------------------------
2021-05-18 20:17:10,582 INFO libqtile dgroups.py:_del():L248 Add dgroup timer with delay 1s
_______________________________ test_images_good _______________________________

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff4df39d0>

    @property
    def default_size(self):
        try:
>           return self._default_size
E           AttributeError: 'Img' object has no attribute '_default_size'

libqtile/images.py:198: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff4df39d0>

    @property
    def default_surface(self):
        try:
>           return self._default_surface
E           AttributeError: 'Img' object has no attribute '_default_surface'

libqtile/images.py:189: AttributeError

During handling of the above exception, another exception occurred:

tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_images_good0')
fake_bar = <libqtile.bar.Bar object at 0x7ffff4bc74f0>
svg_img_as_pypath = local('/build/source/test/data/svg/audio-volume-muted.svg')

    def test_images_good(tmpdir, fake_bar, svg_img_as_pypath):
        """Test BatteryIcon() with a good theme_path

        This theme path does contain all of the required images.
        """
        for name in BatteryIcon.icon_names:
            target = tmpdir.join(name + '.svg')
            svg_img_as_pypath.copy(target)

        batt = BatteryIcon(theme_path=str(tmpdir))
        batt.fontsize = 12
        batt.bar = fake_bar
>       batt.setup_images()

test/widgets/test_battery.py:200:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
libqtile/widget/battery.py:488: in setup_images
    img.resize(height=new_height)
libqtile/images.py:210: in resize
    width0, height0 = self.default_size
libqtile/images.py:200: in default_size
    surf = self.default_surface
libqtile/images.py:191: in default_surface
    surf, fmt = get_cairo_surface(self.bytes_img)
libqtile/images.py:59: in get_cairo_surface
    return _decode_to_image_surface(bytes_img, width, height)
libqtile/images.py:40: in _decode_to_image_surface
    surf, fmt = cairocffi.pixbuf.decode_to_image_surface(bytes_img, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:129: in decode_to_image_surface
    pixbuf, format_name = decode_to_pixbuf(image_data, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:100: in decode_to_pixbuf
    handle_g_error(error, gdk_pixbuf.gdk_pixbuf_loader_close(loader, error))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

error = <cdata 'GError *' 0x82b370>, return_value = 0

    def handle_g_error(error, return_value):
        """Convert a :c:type:`GError**` to a Python :exception:`ImageLoadingError`,
        and raise it.

        """
        error = error[0]
        assert bool(return_value) == (error == ffi.NULL)
        if error != ffi.NULL:
            if error.message != ffi.NULL:
                message = ('Pixbuf error: ' +
                           ffi.string(error.message).decode('utf8', 'replace'))
            else:  # pragma: no cover
                message = 'Pixbuf error'
            glib.g_error_free(error)
>           raise ImageLoadingError(message)
E           cairocffi.pixbuf.ImageLoadingError: Pixbuf error: Unrecognized image file format

/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:64: ImageLoadingError
_______________________________ test_images_good _______________________________

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff4e7ba30>

    @property
    def default_size(self):
        try:
>           return self._default_size
E           AttributeError: 'Img' object has no attribute '_default_size'

libqtile/images.py:198: AttributeError

During handling of the above exception, another exception occurred:

self = <[ImageLoadingError('Pixbuf error: Unrecognized image file format') raised in repr()] Img object at 0x7ffff4e7ba30>

    @property
    def default_surface(self):
        try:
>           return self._default_surface
E           AttributeError: 'Img' object has no attribute '_default_surface'

libqtile/images.py:189: AttributeError

During handling of the above exception, another exception occurred:

tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_images_good1')
fake_bar = <libqtile.bar.Bar object at 0x7ffff4e7b5b0>
svg_img_as_pypath = local('/build/source/test/data/svg/audio-volume-muted.svg')

    def test_images_good(tmpdir, fake_bar, svg_img_as_pypath):
        names = (
            'audio-volume-high.svg',
            'audio-volume-low.svg',
            'audio-volume-medium.svg',
            'audio-volume-muted.svg',
        )
        for name in names:
            target = tmpdir.join(name)
            svg_img_as_pypath.copy(target)

        vol = Volume(theme_path=str(tmpdir))
        vol.bar = fake_bar
>       vol.setup_images()

test/widgets/test_volume.py:28:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
libqtile/widget/volume.py:161: in setup_images
    img.resize(height=new_height)
libqtile/images.py:210: in resize
    width0, height0 = self.default_size
libqtile/images.py:200: in default_size
    surf = self.default_surface
libqtile/images.py:191: in default_surface
    surf, fmt = get_cairo_surface(self.bytes_img)
libqtile/images.py:59: in get_cairo_surface
    return _decode_to_image_surface(bytes_img, width, height)
libqtile/images.py:40: in _decode_to_image_surface
    surf, fmt = cairocffi.pixbuf.decode_to_image_surface(bytes_img, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:129: in decode_to_image_surface
    pixbuf, format_name = decode_to_pixbuf(image_data, width, height)
/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:100: in decode_to_pixbuf
    handle_g_error(error, gdk_pixbuf.gdk_pixbuf_loader_close(loader, error))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

error = <cdata 'GError *' 0x82b120>, return_value = 0

    def handle_g_error(error, return_value):
        """Convert a :c:type:`GError**` to a Python :exception:`ImageLoadingError`,
        and raise it.

        """
        error = error[0]
        assert bool(return_value) == (error == ffi.NULL)
        if error != ffi.NULL:
            if error.message != ffi.NULL:
                message = ('Pixbuf error: ' +
                           ffi.string(error.message).decode('utf8', 'replace'))
            else:  # pragma: no cover
                message = 'Pixbuf error'
            glib.g_error_free(error)
>           raise ImageLoadingError(message)
E           cairocffi.pixbuf.ImageLoadingError: Pixbuf error: Unrecognized image file format

/nix/store/bgsi6v0lqzhf882j8bs7llvqy90nmsv1-python3.8-cairocffi-1.2.0/lib/python3.8/site-packages/cairocffi/pixbuf.py:64: ImageLoadingError
=============================== warnings summary ===============================
test/widgets/test_misc.py::test_thermalsensor_regex_compatibility
  /build/source/libqtile/utils.py:158: UnixCommandNotFound: [Errno 2] No such file or directory: 'sensors'
    warnings.warn(str(err), warning)

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
FAILED test/test_images.py::test_get_cairo_surface[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_images.py::TestImg::test_init[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_images.py::TestImg::test_from_path[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_images.py::TestImg::test_pattern[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_images.py::TestImg::test_pattern_rotate[/build/source/test/data/svg/audio-volume-muted.svg]
FAILED test/test_manager.py::test_default_float[xephyr0-ManagerConfig] - Asse...
FAILED test/test_manager.py::test_user_position[ManagerConfig] - AssertionErr...
FAILED test/test_manager.py::test_only_one_focus[ManagerConfig] - AssertionEr...
FAILED test/test_manager.py::test_only_wm_protocols_focus[ManagerConfig] - As...
FAILED test/test_manager.py::test_only_input_hint_focus[ManagerConfig] - Asse...
FAILED test/test_manager.py::test_no_focus[ManagerConfig] - AssertionError: W...
FAILED test/test_manager.py::test_hints_setting_unsetting[ManagerConfig] - As...
FAILED test/test_manager.py::test_strut_handling[ManagerConfig] - AssertionEr...
FAILED test/test_qtile_cmd.py::test_qtile_cmd[ServerConfig] - FileNotFoundErr...
FAILED test/test_window.py::test_min_size_hint[BareConfig] - AssertionError: ...
FAILED test/test_window.py::test_min_size_hint_no_flag[BareConfig] - Assertio...
FAILED test/test_window.py::test_max_size_hint[BareConfig] - AssertionError: ...
FAILED test/test_window.py::test_max_size_hint_no_flag[BareConfig] - Assertio...
FAILED test/test_window.py::test_both_size_hints[BareConfig] - AssertionError...
FAILED test/widgets/test_battery.py::test_images_good - cairocffi.pixbuf.Imag...
FAILED test/widgets/test_volume.py::test_images_good - cairocffi.pixbuf.Image...
======= 21 failed, 415 passed, 7 skipped, 1 warning in 439.52s (0:07:19) =======
builder for '/nix/store/pxbz2h39rlszis9n9sqs20wkmppvkapz-qtile-0.17.0.drv' failed with exit code 1
error: build of '/nix/store/pxbz2h39rlszis9n9sqs20wkmppvkapz-qtile-0.17.0.drv' failed
```
I also really need to fix this triple wrapper thing, I'm wondering if something such as a squashWrapperHook could be implemented to merge all the export statements in one single wrapper because this becomes quite ridiculous : `...qtile-wrapped-wrapped-wrapped`
