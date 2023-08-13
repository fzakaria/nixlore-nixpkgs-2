From: "L3Nya" <L3Nya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: herbstluftwm
Date: Sun, 13 Aug 2023 21:08:41 +0000
Message-ID: <248973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248973
X-GitHub-Login: L3Nya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *herbstluftwm*

### Build log
```
=================================== FAILURES ===================================
_______ test_complete_keybind_offers_additional_mods_without_duplication _______

hlwm = <conftest.HlwmBridge object at 0x7fffef845f90>

    def test_complete_keybind_offers_additional_mods_without_duplication(hlwm):
        complete = hlwm.complete('keybind Mod2+Mo', partial=True, position=1)
    
>       assert set(complete) == {
            'Mod2+Mod1+',
            'Mod2+Mod3+',
            'Mod2+Mod4+',
            'Mod2+Mod5+',
            'Mod2+Mode_switch ',
        }
E       AssertionError: assert {'Mod2+Mod1+'... 'Mod2+Mod5+'} == {'Mod2+Mod1+'...Mode_switch '}
E         Extra items in the right set:
E         'Mod2+Mode_switch '
E         Use -v to get more diff

../tests/test_keybind.py:183: AssertionError
---------------------------- Captured stdout setup -----------------------------
Running: Xvfb -nolisten tcp -screen 0 800x600x24 -noreset +extension RENDER -displayfd 16
Xvfb is using the display ":0"
hlwm started
---------------------------- Captured stderr setup -----------------------------
_XSERVTransmkdir: Owner of /tmp/.X11-unix should be set to root
EWMH: 0 desktops:
0 managed clients: 
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
/build/herbstluftwm-0.9.5/src/xconnection.cpp: 227: compositing manager = 0
----------------------------- Captured stdout call -----------------------------
Client command ['complete_shell', '1', 'keybind', 'Mod2+Mo'] succeeded with output:
Mod2+Mod1+
Mod2+Mod3+
Mod2+Mod4+
Mod2+Mod5+

--------------------------- Captured stdout teardown ---------------------------
Client command ['version'] succeeded with output:
herbstluftwm 0.9.5
Copyright (c) 2011-2021 Thorsten Wißmann
Released under the Simplified BSD License
xrandr support: on
xinerama support: on

Client command ['echo', 'ping before shutdown'] succeeded with output:
ping before shutdown

--------------------------- Captured stderr teardown ---------------------------
interrupted by signal 15
/build/herbstluftwm-0.9.5/src/main.cpp: 360: Interrupted by signal 15
/build/herbstluftwm-0.9.5/src/xconnection.cpp: 43: Closing display
=========================== short test summary info ============================
FAILED ../tests/test_keybind.py::test_complete_keybind_offers_additional_mods_without_duplication - AssertionError: assert {'Mod2+Mod1+'... 'Mod2+Mod5+'} == {'Mod2+Mod1+'...Mo...
========== 1 failed, 2146 passed, 205 deselected in 975.67s (0:16:15) ==========
/nix/store/rk3g4mxrs84bv1vanqnzpdkhm73ksr0z-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
### Additional context

Builds successfuly, but one test fails. Builds on release-23.05 branch, tho. Tried to use nix-diff, but too much output didn't give any info. Probably "Mode_switch" was deprecated in some X package.

### Notify maintainers

@ThibautMarty

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.11 (Tapir), 23.11.20230704.78419ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/2p1jsxsxv0d0gkybanb5acbpi7sr6rjw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248973
