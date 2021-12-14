From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Tue, 14 Dec 2021 17:08:53 +0000
Message-ID: <150595.c993793449@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#issuecomment-993793449
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sip now works and is able to start the build, which now fails with:
```
    Compiling the project...
    make
    _in_process.py: 'make' failed returning 2
    cd Qsci/ && ( test -e Makefile || /nix/store/8mkvcnwm55ahy2lra5krhc1zxbicx6wx-qtbase-5.12.10-dev/bin/qmake -o Makefile /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmpcvxmua7e/Qsci/Qsci.pro ) && make -f Makefile
    make[1]: Entering directory '/private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmpcvxmua7e/Qsci'
    clang++ -c -pipe -stdlib=libc++ -O2 -fno-exceptions -Wall -W -fPIC -DPy_LIMITED_API=0x03040000 -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -isystem /nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/include/python3.9 -isystem /nix/store/8mkvcnwm55ahy2lra5krhc1zxbicx6wx-qtbase-5.12.10-dev/include/QtGui -isystem /nix/store/8mkvcnwm55ahy2lra5krhc1zxbicx6wx-qtbase-5.12.10-dev/include/QtCore -I. -I/nix/store/jhj8q4vq5x3y943d8r9iyai4flsmmxch-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/jwb156jli8d0236anmjlrxyflpz4ln7a-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I/nix/store/8mkvcnwm55ahy2lra5krhc1zxbicx6wx-qtbase-5.12.10-dev/mkspecs/macx-clang -o sipQscicmodule.o sipQscicmodule.cpp
    /nix/store/imnrnq7sm16zxgxsmi9r0iqlj2jqq9c5-python3.9-PyQt5-5.15.4/lib/python3.9/site-packages/PyQt5/bindings/QtWidgets/qwidget.sip:28:10: fatal error: 'qwidget.h' file not found
    #include <qwidget.h>
             ^~~~~~~~~~~
    1 error generated.
    make[1]: *** [Makefile:553: sipQscicmodule.o] Error 1
    make[1]: Leaving directory '/private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmpcvxmua7e/Qsci'
    make: *** [Makefile:50: sub-Qsci-make_first-ordered] Error 2
    Preparing wheel metadata ... error
WARNING: Discarding file:///private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/QScintilla_src-2.13.1/Python. Command errored out with exit status 1: /nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/bin/python3.9 /nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmp_hg34w_z Check the logs for full command output.
ERROR: Command errored out with exit status 1: /nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/bin/python3.9 /nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmp_hg34w_z Check the logs for full command output.
```
@lsix this issue with qwidget.h seems very similar to #72302, with the new issue that `configure.py` can't be patched anymore. Based on the `sip-install` help, it would seem that in addition to the settings being set to provide the locations for the various qscintilla files, that adding ` --qmake-setting 'QT += widgets' --qmake-setting 'QT += printsupport'` to the build command be an equivalent solution to what was done before, but as seen on this branch the build still fails.
```
$ nix-build $NIXPKGS --run-env -A python3Packages.qscintilla-qt5
[...]
$ sip-install --help
usage: sip-install [-h] [-V] [--quiet] [--verbose] [--build-dir DIR] [--no-distinfo] [--scripts-dir DIR] [--target-dir DIR] [--api-dir DIR] [--android-abi ABI]
                   [--link-full-dll] [--qml-debug] [--jobs N] [--qmake FILE] [--qmake-setting 'NAME += VALUE'] [--spec SPEC] [--concatenate N] [--debug] [--no-docstrings]
                   [--pep484-pyi] [--protected-is-public] [--no-protected-is-public] [--tracing] [--qsci-features-dir DIR] [--qsci-include-dir DIR] [--qsci-library-dir DIR]

Build and install the project.

optional arguments:
[...]
  --qmake-setting 'NAME += VALUE'
                        add the 'NAME += VALUE' setting to any .pro file
[...]
  --qsci-features-dir DIR
                        the qscintilla2.prf features file is in DIR
  --qsci-include-dir DIR
                        the Qsci include file directory is in DIR
  --qsci-library-dir DIR
                        the QScintilla library is in DIR
```
Additionally, I went back and tried to clean up the commit messages to get this closer to a workable PR.
