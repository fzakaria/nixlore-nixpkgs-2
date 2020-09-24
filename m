From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update neovim-qt from 0.2.15 to 0.2.16.1
Date: Thu, 24 Sep 2020 00:51:32 +0000
Message-ID: <98605.c698047249@nixpkgs.nixlore.dev>
In-Reply-To: <98605@nixpkgs.nixlore.dev>
References: <98605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98605#issuecomment-698047249
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it fails to compile with this end of the log (trying with `nix-shell --pure -E 'let p=import ./. {config.useSandbox=true;}; in p.mkShell {buildInputs=[p.neovim-qt];}' --run nvim-qt`):
```
make  -f test/CMakeFiles/check.dir/build.make test/CMakeFiles/check.dir/build
make[3]: Entering directory '/build/source/build'
cd /build/source/build/test && /nix/store/70y1dj79fq7f6486y8clrgngrcfr303q-cmake-3.18.2/bin/ctest
Test project /build/source/build/test
      Start  1: tst_neovimobject
      Start  2: tst_neovimconnector
      Start  3: tst_callallmethods
      Start  4: tst_encoding
      Start  5: tst_msgpackiodevice
      Start  6: tst_input_mac
      Start  7: tst_input_unix
      Start  8: tst_input_win32
 1/11 Test  #2: tst_neovimconnector ..............Child aborted***Exception:   0.10 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


      Start  9: tst_input_common_mac
 2/11 Test  #4: tst_encoding .....................Child aborted***Exception:   0.11 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


      Start 10: tst_input_common_unix
 3/11 Test  #1: tst_neovimobject .................Child aborted***Exception:   0.12 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


      Start 11: tst_input_common_win32
 4/11 Test  #7: tst_input_unix ...................Child aborted***Exception:   0.12 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


 5/11 Test  #3: tst_callallmethods ...............Child aborted***Exception:   0.12 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


 6/11 Test  #6: tst_input_mac ....................Child aborted***Exception:   0.13 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


 7/11 Test  #8: tst_input_win32 ..................Child aborted***Exception:   0.13 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


 8/11 Test  #5: tst_msgpackiodevice ..............Child aborted***Exception:   0.15 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


 9/11 Test  #9: tst_input_common_mac .............Child aborted***Exception:   0.08 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


10/11 Test #10: tst_input_common_unix ............Child aborted***Exception:   0.08 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.


11/11 Test #11: tst_input_common_win32 ...........Child aborted***Exception:   0.08 sec
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.



0% tests passed, 11 tests failed out of 11

Total Test time (real) =   0.20 sec

The following tests FAILED:
          1 - tst_neovimobject (Child aborted)
          2 - tst_neovimconnector (Child aborted)
          3 - tst_callallmethods (Child aborted)
          4 - tst_encoding (Child aborted)
          5 - tst_msgpackiodevice (Child aborted)
          6 - tst_input_mac (Child aborted)
          7 - tst_input_unix (Child aborted)
          8 - tst_input_win32 (Child aborted)
          9 - tst_input_common_mac (Child aborted)
         10 - tst_input_common_unix (Child aborted)
         11 - tst_input_common_win32 (Child aborted)
Errors while running CTest
make[3]: *** [test/CMakeFiles/check.dir/build.make:76: test/CMakeFiles/check] Error 8
make[3]: Leaving directory '/build/source/build'
make[2]: *** [CMakeFiles/Makefile2:978: test/CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory '/build/source/build'
make[1]: *** [CMakeFiles/Makefile2:985: test/CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:554: check] Error 2
builder for '/nix/store/npncywa24r4da94xljqmncw9wqknrrkr-neovim-qt-unwrapped-0.2.16.1.drv' failed with exit code 2
cannot build derivation '/nix/store/5vpxbg06vnrsm5kjvbz7jmvg9p5jck5w-neovim-qt-0.2.16.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5vpxbg06vnrsm5kjvbz7jmvg9p5jck5w-neovim-qt-0.2.16.1.drv' failed
```
