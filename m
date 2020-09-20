From: "gsnewmark" <gsnewmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre 4.23 doesn't start (SIGABRT)
Date: Sun, 20 Sep 2020 13:40:11 +0000
Message-ID: <98322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98322
X-GitHub-Login: gsnewmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After switching to the `unstable` channel from the `20.03` Calibre was upgraded to 4.23.0 (from 4.8.0), but stopped starting with the following error:
```
gsnewmark@hyperion ~> calibre
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

fish: 'calibre' terminated by signal SIGABRT (Abort)
```
**To Reproduce**
Steps to reproduce the behavior:
1. Be on `20.03` NixOS channel and install Calibre 4.8.0
2. Switch channel to `unstable` `sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos`
3. Perform the system upgrade (it will also upgrade Calibre to 4.23.0) `sudo nixos-rebuild switch --upgrade`
4. Try to start the `calibre`

**Expected behavior**
Calibre should start successfully.

**Additional context**
It seems the problem is with incorrect `qtbase` version being used by the package:
```
gsnewmark@hyperion ~ [SIGABRT]> QT_DEBUG_PLUGINS=1 LD_DEBUG=libs calibre
...
     24553:	/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5: error: symbol lookup error: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API (fatal)
Cannot load library /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so: (/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API)
QLibraryPrivate::loadPlugin failed on "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so: (/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

fish: 'QT_DEBUG_PLUGINS=1 LD_DEBUG=lib…' terminated by signal SIGABRT (Abort)
```
Full debug stacktrace:

  Click to expand!
```
gsnewmark@hyperion ~ [SIGABRT]> QT_DEBUG_PLUGINS=1 LD_DEBUG=libs calibre
     24553:	find library=libdl.so.2 [0]; searching
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64/x86_64/libdl.so.2
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64/libdl.so.2
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64/libdl.so.2
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/libdl.so.2
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64/x86_64/libdl.so.2
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64/libdl.so.2
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64/libdl.so.2
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libdl.so.2
     24553:	
     24553:	find library=libc.so.6 [0]; searching
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libc.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libc.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libdl.so.2
     24553:	
     24553:	
     24553:	initialize program: /nix/store/6ffp6xbr6j2ryqw2dafbbvv55ggq16iv-bash-4.4-p23/bin/bash
     24553:	
     24553:	
     24553:	transferring control: /nix/store/6ffp6xbr6j2ryqw2dafbbvv55ggq16iv-bash-4.4-p23/bin/bash
     24553:	
     24553:	find library=libpython3.8.so.1.0 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/tls/x86_64/x86_64:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/tls/x86_64:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/tls/x86_64:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/tls:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/x86_64/x86_64:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/x86_64:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/x86_64:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/tls/x86_64/x86_64/libpython3.8.so.1.0
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/tls/x86_64/libpython3.8.so.1.0
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/tls/x86_64/libpython3.8.so.1.0
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/tls/libpython3.8.so.1.0
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/x86_64/x86_64/libpython3.8.so.1.0
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/x86_64/libpython3.8.so.1.0
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/x86_64/libpython3.8.so.1.0
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libpython3.8.so.1.0
     24553:	
     24553:	find library=libpthread.so.0 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libpthread.so.0
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/tls/libpthread.so.0
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libpthread.so.0
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/tls/libpthread.so.0
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/x86_64/libpthread.so.0
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libpthread.so.0
     24553:	
     24553:	find library=libdl.so.2 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libdl.so.2
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libdl.so.2
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libdl.so.2
     24553:	
     24553:	find library=libcrypt.so.1 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libcrypt.so.1
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libcrypt.so.1
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libcrypt.so.1
     24553:	
     24553:	find library=libncursesw.so.6 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libncursesw.so.6
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libncursesw.so.6
     24553:	
     24553:	find library=libutil.so.1 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libutil.so.1
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libutil.so.1
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libutil.so.1
     24553:	
     24553:	find library=libm.so.6 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libm.so.6
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libm.so.6
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libm.so.6
     24553:	
     24553:	find library=libgcc_s.so.1 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libgcc_s.so.1
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libgcc_s.so.1
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libgcc_s.so.1
     24553:	
     24553:	find library=libc.so.6 [0]; searching
     24553:	 search path=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib:/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python)
     24553:	  trying file=/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libc.so.6
     24553:	  trying file=/nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libc.so.6
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libc.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libpthread.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libc.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libgcc_s.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libm.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libutil.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/138x8p6gs3ghy25iaji4bd4hrbb1801x-ncurses-6.2/lib/libncursesw.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libcrypt.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libdl.so.2
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/libpython3.8.so.1.0
     24553:	
     24553:	
     24553:	initialize program: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python
     24553:	
     24553:	
     24553:	transferring control: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_heapq.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/math.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_bisect.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_sha512.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_random.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/fcntl.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	find library=libz.so.1 [0]; searching
     24553:	 search path=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/tls/x86_64/x86_64:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/tls/x86_64:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/tls/x86_64:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/tls:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/x86_64/x86_64:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/x86_64:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/x86_64:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/zlib.cpython-38-x86_64-linux-gnu.so)
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/tls/x86_64/x86_64/libz.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/tls/x86_64/libz.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/tls/x86_64/libz.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/tls/libz.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/x86_64/x86_64/libz.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/x86_64/libz.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/x86_64/libz.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libz.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libz.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/zlib.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	find library=libbz2.so.1 [0]; searching
     24553:	 search path=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/tls/x86_64/x86_64:/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/tls/x86_64:/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/tls/x86_64:/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/tls:/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/x86_64/x86_64:/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/x86_64:/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/x86_64:/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_bz2.cpython-38-x86_64-linux-gnu.so)
     24553:	  trying file=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/tls/x86_64/x86_64/libbz2.so.1
     24553:	  trying file=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/tls/x86_64/libbz2.so.1
     24553:	  trying file=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/tls/x86_64/libbz2.so.1
     24553:	  trying file=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/tls/libbz2.so.1
     24553:	  trying file=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/x86_64/x86_64/libbz2.so.1
     24553:	  trying file=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/x86_64/libbz2.so.1
     24553:	  trying file=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/x86_64/libbz2.so.1
     24553:	  trying file=/nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/libbz2.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/lgf91sh6j7pv2fm500vld1cy336jn8xc-bzip2-1.0.6.0.1/lib/libbz2.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_bz2.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	find library=liblzma.so.5 [0]; searching
     24553:	 search path=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/tls/x86_64/x86_64:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/tls/x86_64:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/tls/x86_64:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/tls:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/x86_64/x86_64:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/x86_64:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/x86_64:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_lzma.cpython-38-x86_64-linux-gnu.so)
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/tls/x86_64/x86_64/liblzma.so.5
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/tls/x86_64/liblzma.so.5
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/tls/x86_64/liblzma.so.5
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/tls/liblzma.so.5
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/x86_64/x86_64/liblzma.so.5
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/x86_64/liblzma.so.5
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/x86_64/liblzma.so.5
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/liblzma.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/liblzma.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_lzma.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/grp.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/resource.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/speedup.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_datetime.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_json.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_struct.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	find library=libstdc++.so.6 [0]; searching
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libstdc++.so.6
     24553:	 search path=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/tls/x86_64/x86_64:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/tls/x86_64:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/tls/x86_64:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/tls:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/x86_64/x86_64:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/x86_64:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/x86_64:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib		(RUNPATH from file /nix/store/7ch0a6gs3sph3w4pv21gqnaz54pxmz1w-python3.8-msgpack-1.0.0/lib/python3.8/site-packages/msgpack/_cmsgpack.cpython-38-x86_64-linux-gnu.so)
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/tls/x86_64/x86_64/libstdc++.so.6
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/tls/x86_64/libstdc++.so.6
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/tls/x86_64/libstdc++.so.6
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/tls/libstdc++.so.6
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/x86_64/x86_64/libstdc++.so.6
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/x86_64/libstdc++.so.6
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/x86_64/libstdc++.so.6
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/libstdc++.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/libstdc++.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/7ch0a6gs3sph3w4pv21gqnaz54pxmz1w-python3.8-msgpack-1.0.0/lib/python3.8/site-packages/msgpack/_cmsgpack.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/binascii.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	find library=libicudata.so.67 [0]; searching
     24553:	 search path=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/tls/x86_64/x86_64:/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/tls/x86_64:/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/tls/x86_64:/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/tls:/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/x86_64/x86_64:/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/x86_64:/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/x86_64:/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib		(RUNPATH from file /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/icu.so)
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/tls/x86_64/x86_64/libicudata.so.67
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/tls/x86_64/libicudata.so.67
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/tls/x86_64/libicudata.so.67
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/tls/libicudata.so.67
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/x86_64/x86_64/libicudata.so.67
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/x86_64/libicudata.so.67
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/x86_64/libicudata.so.67
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libicudata.so.67
     24553:	
     24553:	find library=libicui18n.so.67 [0]; searching
     24553:	 search path=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib		(RUNPATH from file /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/icu.so)
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libicui18n.so.67
     24553:	
     24553:	find library=libicuuc.so.67 [0]; searching
     24553:	 search path=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib		(RUNPATH from file /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/icu.so)
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libicuuc.so.67
     24553:	
     24553:	find library=libicuio.so.67 [0]; searching
     24553:	 search path=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib:/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib		(RUNPATH from file /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/icu.so)
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libicuio.so.67
     24553:	
     24553:	
     24553:	calling init: /nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libicuuc.so.67
     24553:	
     24553:	
     24553:	calling init: /nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libicui18n.so.67
     24553:	
     24553:	
     24553:	calling init: /nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libicuio.so.67
     24553:	
     24553:	
     24553:	calling init: /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/icu.so
     24553:	
     24553:	find library=libdbus-1.so.3 [0]; searching
     24553:	 search path=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/tls/x86_64/x86_64:/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/tls/x86_64:/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/tls/x86_64:/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/tls:/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/x86_64/x86_64:/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/x86_64:/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/x86_64:/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib		(RUNPATH from file /nix/store/85ks7137vs8zdby39fh44dy9rjwj81wv-python3.8-dbus-python-1.2.16/lib/python3.8/site-packages/_dbus_bindings.so)
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/tls/x86_64/x86_64/libdbus-1.so.3
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/tls/x86_64/libdbus-1.so.3
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/tls/x86_64/libdbus-1.so.3
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/tls/libdbus-1.so.3
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/x86_64/x86_64/libdbus-1.so.3
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/x86_64/libdbus-1.so.3
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/x86_64/libdbus-1.so.3
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/libdbus-1.so.3
     24553:	
     24553:	find library=libsystemd.so.0 [0]; searching
     24553:	 search path=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/tls/x86_64/x86_64:/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/tls/x86_64:/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/tls/x86_64:/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/tls:/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/x86_64/x86_64:/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/x86_64:/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/x86_64:/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib		(RUNPATH from file /nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/libdbus-1.so.3)
     24553:	  trying file=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/tls/x86_64/x86_64/libsystemd.so.0
     24553:	  trying file=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/tls/x86_64/libsystemd.so.0
     24553:	  trying file=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/tls/x86_64/libsystemd.so.0
     24553:	  trying file=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/tls/libsystemd.so.0
     24553:	  trying file=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/x86_64/x86_64/libsystemd.so.0
     24553:	  trying file=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/x86_64/libsystemd.so.0
     24553:	  trying file=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/x86_64/libsystemd.so.0
     24553:	  trying file=/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/libsystemd.so.0
     24553:	
     24553:	find library=librt.so.1 [0]; searching
     24553:	 search path=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/tls/x86_64/x86_64:/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/tls/x86_64:/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/tls/x86_64:/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/tls:/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/x86_64/x86_64:/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/x86_64:/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/x86_64:/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/tls/x86_64/x86_64:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/tls/x86_64:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/tls/x86_64:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/tls:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/x86_64/x86_64:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/x86_64:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/x86_64:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/tls/x86_64/x86_64:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/tls/x86_64:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/tls/x86_64:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/tls:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/x86_64/x86_64:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/x86_64:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/x86_64:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib		(RUNPATH from file /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/libsystemd.so.0)
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/tls/x86_64/x86_64/librt.so.1
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/tls/x86_64/librt.so.1
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/tls/x86_64/librt.so.1
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/tls/librt.so.1
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/x86_64/x86_64/librt.so.1
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/x86_64/librt.so.1
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/x86_64/librt.so.1
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/librt.so.1
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/librt.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/tls/x86_64/x86_64/librt.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/tls/x86_64/librt.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/tls/x86_64/librt.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/tls/librt.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/x86_64/x86_64/librt.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/x86_64/librt.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/x86_64/librt.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/librt.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/tls/x86_64/x86_64/librt.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/tls/x86_64/librt.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/tls/x86_64/librt.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/tls/librt.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/x86_64/x86_64/librt.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/x86_64/librt.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/x86_64/librt.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/librt.so.1
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/librt.so.1
     24553:	
     24553:	find library=liblz4.so.1 [0]; searching
     24553:	 search path=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib		(RUNPATH from file /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/libsystemd.so.0)
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/liblz4.so.1
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/liblz4.so.1
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/liblz4.so.1
     24553:	  trying file=/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/liblz4.so.1
     24553:	
     24553:	find library=libcap.so.2 [0]; searching
     24553:	 search path=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib		(RUNPATH from file /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/libsystemd.so.0)
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/libcap.so.2
     24553:	
     24553:	find library=libgcrypt.so.20 [0]; searching
     24553:	 search path=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib:/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib:/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib:/nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib		(RUNPATH from file /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/libsystemd.so.0)
     24553:	  trying file=/nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/libgcrypt.so.20
     24553:	  trying file=/nix/store/98qzp0pnpdl5wxnf67yvqrf3qdzd43mb-xz-5.2.5/lib/libgcrypt.so.20
     24553:	  trying file=/nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/libgcrypt.so.20
     24553:	
     24553:	find library=libgpg-error.so.0 [0]; searching
     24553:	 search path=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/tls/x86_64/x86_64:/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/tls/x86_64:/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/tls/x86_64:/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/tls:/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/x86_64/x86_64:/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/x86_64:/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/x86_64:/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib		(RUNPATH from file /nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/libgcrypt.so.20)
     24553:	  trying file=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/tls/x86_64/x86_64/libgpg-error.so.0
     24553:	  trying file=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/tls/x86_64/libgpg-error.so.0
     24553:	  trying file=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/tls/x86_64/libgpg-error.so.0
     24553:	  trying file=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/tls/libgpg-error.so.0
     24553:	  trying file=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/x86_64/x86_64/libgpg-error.so.0
     24553:	  trying file=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/x86_64/libgpg-error.so.0
     24553:	  trying file=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/x86_64/libgpg-error.so.0
     24553:	  trying file=/nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/libgpg-error.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/nbwd14vwx45ywgyqsxnrx7ax684b05xp-libgpg-error-1.38/lib/libgpg-error.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/1kdbasszvn21rhywqbaij43pq14a3yjk-libgcrypt-1.8.6/lib/libgcrypt.so.20
     24553:	
     24553:	
     24553:	calling init: /nix/store/dvcfrjz0ix9jw0ykv7yhw3n7q1ds8v9w-libcap-2.27-lib/lib/libcap.so.2
     24553:	
     24553:	
     24553:	calling init: /nix/store/qvy5062hjpffxr8ind00ifg13917ab4j-lz4-1.9.2/lib/liblz4.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/librt.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/libsystemd.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/libdbus-1.so.3
     24553:	
     24553:	
     24553:	calling init: /nix/store/85ks7137vs8zdby39fh44dy9rjwj81wv-python3.8-dbus-python-1.2.16/lib/python3.8/site-packages/_dbus_bindings.so
     24553:	
     24553:	find library=libexpat.so.1 [0]; searching
     24553:	 search path=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/tls/x86_64/x86_64:/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/tls/x86_64:/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/tls/x86_64:/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/tls:/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/x86_64/x86_64:/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/x86_64:/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/x86_64:/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib		(RUNPATH from file /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/pyexpat.cpython-38-x86_64-linux-gnu.so)
     24553:	  trying file=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/tls/x86_64/x86_64/libexpat.so.1
     24553:	  trying file=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/tls/x86_64/libexpat.so.1
     24553:	  trying file=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/tls/x86_64/libexpat.so.1
     24553:	  trying file=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/tls/libexpat.so.1
     24553:	  trying file=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/x86_64/x86_64/libexpat.so.1
     24553:	  trying file=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/x86_64/libexpat.so.1
     24553:	  trying file=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/x86_64/libexpat.so.1
     24553:	  trying file=/nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/libexpat.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/z8n258fss7gi6p8n3fkq5jhbyv7lajq1-expat-2.2.8/lib/libexpat.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/pyexpat.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	find library=libglib-2.0.so.0 [0]; searching
     24553:	 search path=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/tls/x86_64/x86_64:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/tls/x86_64:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/tls/x86_64:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/tls:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/x86_64/x86_64:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/x86_64:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/x86_64:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib		(RUNPATH from file /nix/store/85ks7137vs8zdby39fh44dy9rjwj81wv-python3.8-dbus-python-1.2.16/lib/python3.8/site-packages/_dbus_bindings.so)
     24553:	  trying file=/nix/store/mlydpv3idjznxczsfx5ihv6dsvkg4ny7-dbus-1.12.20-lib/lib/libglib-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/tls/x86_64/x86_64/libglib-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/tls/x86_64/libglib-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/tls/x86_64/libglib-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/tls/libglib-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/x86_64/x86_64/libglib-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/x86_64/libglib-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/x86_64/libglib-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/libglib-2.0.so.0
     24553:	
     24553:	find library=libpcre.so.1 [0]; searching
     24553:	 search path=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/tls/x86_64/x86_64:/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/tls/x86_64:/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/tls/x86_64:/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/tls:/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/x86_64/x86_64:/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/x86_64:/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/x86_64:/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib		(RUNPATH from file /nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/libglib-2.0.so.0)
     24553:	  trying file=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/tls/x86_64/x86_64/libpcre.so.1
     24553:	  trying file=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/tls/x86_64/libpcre.so.1
     24553:	  trying file=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/tls/x86_64/libpcre.so.1
     24553:	  trying file=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/tls/libpcre.so.1
     24553:	  trying file=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/x86_64/x86_64/libpcre.so.1
     24553:	  trying file=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/x86_64/libpcre.so.1
     24553:	  trying file=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/x86_64/libpcre.so.1
     24553:	  trying file=/nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/libpcre.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/78hlxpng1g6hqg064mdq4rk9cfcp30da-pcre-8.44/lib/libpcre.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/libglib-2.0.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/85ks7137vs8zdby39fh44dy9rjwj81wv-python3.8-dbus-python-1.2.16/lib/python3.8/site-packages/_dbus_glib_bindings.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/Qt.so
     24553:	
     24553:	find library=libQt5Core.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/tls/x86_64/x86_64:/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/tls/x86_64:/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/tls/x86_64:/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/tls:/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/x86_64/x86_64:/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/x86_64:/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/x86_64:/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/tls/x86_64/x86_64/libQt5Core.so.5
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/tls/x86_64/libQt5Core.so.5
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/tls/x86_64/libQt5Core.so.5
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/tls/libQt5Core.so.5
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/x86_64/x86_64/libQt5Core.so.5
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/x86_64/libQt5Core.so.5
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/x86_64/libQt5Core.so.5
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Core.so.5
     24553:	
     24553:	find library=libpcre2-16.so.0 [0]; searching
     24553:	 search path=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/tls/x86_64/x86_64:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/tls/x86_64:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/tls/x86_64:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/tls:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/x86_64/x86_64:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/x86_64:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/x86_64:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib		(RUNPATH from file /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/icu.so)
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libpcre2-16.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libpcre2-16.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/tls/x86_64/x86_64/libpcre2-16.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/tls/x86_64/libpcre2-16.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/tls/x86_64/libpcre2-16.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/tls/libpcre2-16.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/x86_64/x86_64/libpcre2-16.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/x86_64/libpcre2-16.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/x86_64/libpcre2-16.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/libpcre2-16.so.0
     24553:	
     24553:	find library=libgthread-2.0.so.0 [0]; searching
     24553:	 search path=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib:/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib		(RUNPATH from file /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/icu.so)
     24553:	  trying file=/nix/store/4sw4qy46rxrigi9xliqkn69jvywblf63-icu4c-67.1/lib/libgthread-2.0.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libgthread-2.0.so.0
     24553:	  trying file=/nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/libgthread-2.0.so.0
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/libgthread-2.0.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/libgthread-2.0.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/a7y8xjdxarhsya8n180m35p05h7khgib-pcre2-10.35/lib/libpcre2-16.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Core.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/cjpazii6x2fz9a0j723r6s1qcj1vr90q-python3.8-PyQt5.sip-4.19.22/lib/python3.8/site-packages/PyQt5/sip.so
     24553:	
     24553:	find library=libQt5DBus.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5DBus.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5DBus.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtDBus.so
     24553:	
     24553:	find library=libQt5Gui.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Gui.so.5
     24553:	
     24553:	find library=libGL.so.1 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libGL.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64/x86_64/libGL.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64/libGL.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/x86_64/libGL.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/tls/libGL.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64/x86_64/libGL.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64/libGL.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/x86_64/libGL.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libGL.so.1
     24553:	
     24553:	find library=libpng16.so.16 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/tls/x86_64/x86_64:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/tls/x86_64:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/tls/x86_64:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/tls:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/x86_64/x86_64:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/x86_64:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/x86_64:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/tls/x86_64/x86_64:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/tls/x86_64:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/tls/x86_64:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/tls:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/x86_64/x86_64:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/x86_64:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/x86_64:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libpng16.so.16
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libpng16.so.16
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libpng16.so.16
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/tls/x86_64/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/tls/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/tls/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/tls/libpng16.so.16
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/x86_64/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/libpng16.so.16
     24553:	  trying file=/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/tls/x86_64/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/tls/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/tls/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/tls/libpng16.so.16
     24553:	  trying file=/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/x86_64/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/x86_64/libpng16.so.16
     24553:	  trying file=/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/libpng16.so.16
     24553:	
     24553:	find library=libharfbuzz.so.0 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib:/nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libharfbuzz.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libharfbuzz.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libharfbuzz.so.0
     24553:	  trying file=/nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/libharfbuzz.so.0
     24553:	
     24553:	find library=libGLX.so.0 [0]; searching
     24553:	 search path=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/tls/x86_64/x86_64:/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/tls/x86_64:/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/tls/x86_64:/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/tls:/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/x86_64/x86_64:/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/x86_64:/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/x86_64:/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib		(RUNPATH from file /nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libGL.so.1)
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/tls/x86_64/x86_64/libGLX.so.0
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/tls/x86_64/libGLX.so.0
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/tls/x86_64/libGLX.so.0
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/tls/libGLX.so.0
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/x86_64/x86_64/libGLX.so.0
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/x86_64/libGLX.so.0
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/x86_64/libGLX.so.0
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/libGLX.so.0
     24553:	
     24553:	find library=libX11.so.6 [0]; searching
     24553:	 search path=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib		(RUNPATH from file /nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libGL.so.1)
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/libX11.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64/x86_64/libX11.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64/libX11.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/x86_64/libX11.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/tls/libX11.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64/x86_64/libX11.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64/libX11.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/x86_64/libX11.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libX11.so.6
     24553:	
     24553:	find library=libXext.so.6 [0]; searching
     24553:	 search path=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib		(RUNPATH from file /nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libGL.so.1)
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/libXext.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libXext.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64/x86_64/libXext.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64/libXext.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/x86_64/libXext.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/tls/libXext.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64/x86_64/libXext.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64/libXext.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/x86_64/libXext.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libXext.so.6
     24553:	
     24553:	find library=libGLdispatch.so.0 [0]; searching
     24553:	 search path=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib		(RUNPATH from file /nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libGL.so.1)
     24553:	  trying file=/nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/libGLdispatch.so.0
     24553:	
     24553:	find library=libfreetype.so.6 [0]; searching
     24553:	 search path=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/tls/x86_64/x86_64:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/tls/x86_64:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/tls/x86_64:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/tls:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/x86_64/x86_64:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/x86_64:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/x86_64:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib		(RUNPATH from file /nix/store/85ks7137vs8zdby39fh44dy9rjwj81wv-python3.8-dbus-python-1.2.16/lib/python3.8/site-packages/_dbus_glib_bindings.so)
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/libfreetype.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/tls/x86_64/x86_64/libfreetype.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/tls/x86_64/libfreetype.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/tls/x86_64/libfreetype.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/tls/libfreetype.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/x86_64/x86_64/libfreetype.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/x86_64/libfreetype.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/x86_64/libfreetype.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libfreetype.so.6
     24553:	
     24553:	find library=libgraphite2.so.3 [0]; searching
     24553:	 search path=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64:/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib		(RUNPATH from file /nix/store/85ks7137vs8zdby39fh44dy9rjwj81wv-python3.8-dbus-python-1.2.16/lib/python3.8/site-packages/_dbus_glib_bindings.so)
     24553:	  trying file=/nix/store/s4i871s8b2prhpcmv61q0vxfa1qxlr0g-glib-2.64.5/lib/libgraphite2.so.3
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libgraphite2.so.3
     24553:	  trying file=/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64/x86_64/libgraphite2.so.3
     24553:	  trying file=/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64/libgraphite2.so.3
     24553:	  trying file=/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/x86_64/libgraphite2.so.3
     24553:	  trying file=/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/tls/libgraphite2.so.3
     24553:	  trying file=/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64/x86_64/libgraphite2.so.3
     24553:	  trying file=/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64/libgraphite2.so.3
     24553:	  trying file=/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/x86_64/libgraphite2.so.3
     24553:	  trying file=/nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/libgraphite2.so.3
     24553:	
     24553:	find library=libxcb.so.1 [0]; searching
     24553:	 search path=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/tls/x86_64/x86_64:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/tls/x86_64:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/tls/x86_64:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/tls:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/x86_64/x86_64:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/x86_64:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/x86_64:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib		(RUNPATH from file /nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libX11.so.6)
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/tls/x86_64/x86_64/libxcb.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/tls/x86_64/libxcb.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/tls/x86_64/libxcb.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/tls/libxcb.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/x86_64/x86_64/libxcb.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/x86_64/libxcb.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/x86_64/libxcb.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb.so.1
     24553:	
     24553:	find library=libXau.so.6 [0]; searching
     24553:	 search path=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/tls/x86_64/x86_64:/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/tls/x86_64:/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/tls/x86_64:/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/tls:/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/x86_64/x86_64:/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/x86_64:/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/x86_64:/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib		(RUNPATH from file /nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb.so.1)
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/tls/x86_64/x86_64/libXau.so.6
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/tls/x86_64/libXau.so.6
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/tls/x86_64/libXau.so.6
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/tls/libXau.so.6
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/x86_64/x86_64/libXau.so.6
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/x86_64/libXau.so.6
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/x86_64/libXau.so.6
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/libXau.so.6
     24553:	
     24553:	find library=libXdmcp.so.6 [0]; searching
     24553:	 search path=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64:/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib		(RUNPATH from file /nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb.so.1)
     24553:	  trying file=/nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/libXdmcp.so.6
     24553:	  trying file=/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64/x86_64/libXdmcp.so.6
     24553:	  trying file=/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64/libXdmcp.so.6
     24553:	  trying file=/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/x86_64/libXdmcp.so.6
     24553:	  trying file=/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/tls/libXdmcp.so.6
     24553:	  trying file=/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64/x86_64/libXdmcp.so.6
     24553:	  trying file=/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64/libXdmcp.so.6
     24553:	  trying file=/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/x86_64/libXdmcp.so.6
     24553:	  trying file=/nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/libXdmcp.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/x870b4p7adw531sm5agx5czbvrr62kr3-libXdmcp-1.1.3/lib/libXdmcp.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/061b3f1f31gi9qgsqsml201vlbkqlmbp-libXau-1.0.9/lib/libXau.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/ix3njkvhywf5p579csjyq64i176zxcsn-graphite2-1.3.14/lib/libgraphite2.so.3
     24553:	
     24553:	
     24553:	calling init: /nix/store/dwy1f99xzdqgzxx7b96xw4fjdmhml7vf-libpng-apng-1.6.37/lib/libpng16.so.16
     24553:	
     24553:	
     24553:	calling init: /nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libfreetype.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/libGLdispatch.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libX11.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libXext.so.6
     24553:	
     24553:	
     24553:	calling init: /nix/store/1zw5pqz89h38y1z5j9a7js93pj5pb2g6-libglvnd-1.3.2/lib/libGLX.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/03b8jvwpbk95ifgh8lnxgiiad6pkxsyn-harfbuzz-2.7.1/lib/libharfbuzz.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libGL.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Gui.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtGui.so
     24553:	
     24553:	find library=libQt5Network.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Network.so.5
     24553:	
     24553:	find library=libgssapi_krb5.so.2 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/tls/x86_64/x86_64:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/tls/x86_64:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/tls/x86_64:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/tls:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/x86_64/x86_64:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/x86_64:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/x86_64:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/tls/x86_64/x86_64:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/tls/x86_64:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/tls/x86_64:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/tls:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/x86_64/x86_64:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/x86_64:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/x86_64:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/tls/x86_64/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/tls/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/tls/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/tls/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/x86_64/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/tls/x86_64/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/tls/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/tls/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/tls/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/x86_64/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/x86_64/libgssapi_krb5.so.2
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libgssapi_krb5.so.2
     24553:	
     24553:	find library=libssl.so.1.1 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libssl.so.1.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libssl.so.1.1
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/libssl.so.1.1
     24553:	
     24553:	find library=libcrypto.so.1.1 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib:/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libcrypto.so.1.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libcrypto.so.1.1
     24553:	  trying file=/nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/libcrypto.so.1.1
     24553:	
     24553:	find library=libkrb5.so.3 [0]; searching
     24553:	 search path=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib		(RUNPATH from file /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Network.so.5)
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libkrb5.so.3
     24553:	
     24553:	find library=libk5crypto.so.3 [0]; searching
     24553:	 search path=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib		(RUNPATH from file /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Network.so.5)
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libk5crypto.so.3
     24553:	
     24553:	find library=libcom_err.so.3 [0]; searching
     24553:	 search path=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib		(RUNPATH from file /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Network.so.5)
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libcom_err.so.3
     24553:	
     24553:	find library=libkrb5support.so.0 [0]; searching
     24553:	 search path=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib		(RUNPATH from file /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Network.so.5)
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libkrb5support.so.0
     24553:	
     24553:	find library=libkeyutils.so.1 [0]; searching
     24553:	 search path=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib		(RUNPATH from file /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Network.so.5)
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libkeyutils.so.1
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64/x86_64/libkeyutils.so.1
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64/libkeyutils.so.1
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/x86_64/libkeyutils.so.1
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/tls/libkeyutils.so.1
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64/x86_64/libkeyutils.so.1
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64/libkeyutils.so.1
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/x86_64/libkeyutils.so.1
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/libkeyutils.so.1
     24553:	
     24553:	find library=libresolv.so.2 [0]; searching
     24553:	 search path=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib:/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib		(RUNPATH from file /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Network.so.5)
     24553:	  trying file=/nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libresolv.so.2
     24553:	  trying file=/nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/libresolv.so.2
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libresolv.so.2
     24553:	
     24553:	
     24553:	calling init: /nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libresolv.so.2
     24553:	
     24553:	
     24553:	calling init: /nix/store/1ylxwpi60zrsfmd85gcbxzf342893qr4-keyutils-1.6.1-lib/lib/libkeyutils.so.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libkrb5support.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libcom_err.so.3
     24553:	
     24553:	
     24553:	calling init: /nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libk5crypto.so.3
     24553:	
     24553:	
     24553:	calling init: /nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libkrb5.so.3
     24553:	
     24553:	
     24553:	calling init: /nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/libcrypto.so.1.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/zcrf6m8p9di31vrj6qqzskdg9gx2sn5n-openssl-1.1.1g/lib/libssl.so.1.1
     24553:	
     24553:	
     24553:	calling init: /nix/store/hgn0pdimpnpcrnk1s9gfa88xsrfav6am-libkrb5-1.18/lib/libgssapi_krb5.so.2
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Network.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtNetwork.so
     24553:	
     24553:	find library=libQt5Qml.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/tls/x86_64/x86_64:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/tls/x86_64:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/tls/x86_64:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/tls:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/x86_64/x86_64:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/x86_64:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/x86_64:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Qml.so.5
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libQt5Qml.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/tls/x86_64/x86_64/libQt5Qml.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/tls/x86_64/libQt5Qml.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/tls/x86_64/libQt5Qml.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/tls/libQt5Qml.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/x86_64/x86_64/libQt5Qml.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/x86_64/libQt5Qml.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/x86_64/libQt5Qml.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Qml.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Qml.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtQml.so
     24553:	
     24553:	find library=libQt5Widgets.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Widgets.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Widgets.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtWidgets.so
     24553:	
     24553:	find library=libQt5Xml.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Xml.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Xml.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtXml.so
     24553:	
     24553:	find library=libQt5OpenGL.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5OpenGL.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5OpenGL.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtOpenGL.so
     24553:	
     24553:	find library=libQt5PrintSupport.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5PrintSupport.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5PrintSupport.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtPrintSupport.so
     24553:	
     24553:	find library=libQt5Quick.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Quick.so.5
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libQt5Quick.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5
     24553:	
     24553:	find library=libQt5QmlModels.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5QmlModels.so.5
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libQt5QmlModels.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5QmlModels.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5QmlModels.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtQuick.so
     24553:	
     24553:	find library=libQt5Sql.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Sql.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Sql.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtSql.so
     24553:	
     24553:	find library=libQt5Svg.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/tls/x86_64/x86_64:/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/tls/x86_64:/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/tls/x86_64:/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/tls:/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/x86_64/x86_64:/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/x86_64:/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/x86_64:/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib	(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Svg.so.5
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libQt5Svg.so.5
     24553:	  trying file=/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/tls/x86_64/x86_64/libQt5Svg.so.5
     24553:	  trying file=/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/tls/x86_64/libQt5Svg.so.5
     24553:	  trying file=/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/tls/x86_64/libQt5Svg.so.5
     24553:	  trying file=/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/tls/libQt5Svg.so.5
     24553:	  trying file=/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/x86_64/x86_64/libQt5Svg.so.5
     24553:	  trying file=/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/x86_64/libQt5Svg.so.5
     24553:	  trying file=/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/x86_64/libQt5Svg.so.5
     24553:	  trying file=/nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/libQt5Svg.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/hzrs0qvi3nhpaw088bldbqi3ngaxp893-qtsvg-5.15.0/lib/libQt5Svg.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtSvg.so
     24553:	
     24553:	find library=libQt5Test.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Test.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5Test.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtTest.so
     24553:	
     24553:	find library=libQt5QuickWidgets.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5QuickWidgets.so.5
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libQt5QuickWidgets.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5QuickWidgets.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5QuickWidgets.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtQuickWidgets.so
     24553:	
     24553:	find library=libQt5WebChannel.so.5 [0]; searching
     24553:	 search path=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib:/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib		(RUNPATH from file /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtCore.so)
     24553:	  trying file=/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0/lib/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5WebChannel.so.5
     24553:	 search path=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib		(system search path)
     24553:	  trying file=/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib/libQt5WebChannel.so.5
     24553:	 search path=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib:/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/tls/x86_64/x86_64:/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/tls/x86_64:/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/tls/x86_64:/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/tls:/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/x86_64/x86_64:/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/x86_64:/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/x86_64:/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib		(RUNPATH from file /nix/store/7ch0a6gs3sph3w4pv21gqnaz54pxmz1w-python3.8-msgpack-1.0.0/lib/python3.8/site-packages/msgpack/_cmsgpack.cpython-38-x86_64-linux-gnu.so)
     24553:	  trying file=/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/tls/x86_64/x86_64/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/tls/x86_64/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/tls/x86_64/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/tls/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/x86_64/x86_64/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/x86_64/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/x86_64/libQt5WebChannel.so.5
     24553:	  trying file=/nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/libQt5WebChannel.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/libQt5WebChannel.so.5
     24553:	
     24553:	
     24553:	calling init: /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages/PyQt5/QtWebChannel.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_hashlib.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_blake2.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_sha3.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_socket.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/select.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_ssl.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_posixsubprocess.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_queue.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	find library=libsqlite3.so.0 [0]; searching
     24553:	 search path=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/tls/x86_64/x86_64:/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/tls/x86_64:/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/tls/x86_64:/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/tls:/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/x86_64/x86_64:/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/x86_64:/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/x86_64:/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib		(RUNPATH from file /nix/store/8n056v7av0m9y55i60d74xlciciqq677-python3.8-apsw-3.33.0-r1/lib/python3.8/site-packages/apsw.cpython-38-x86_64-linux-gnu.so)
     24553:	  trying file=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/tls/x86_64/x86_64/libsqlite3.so.0
     24553:	  trying file=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/tls/x86_64/libsqlite3.so.0
     24553:	  trying file=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/tls/x86_64/libsqlite3.so.0
     24553:	  trying file=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/tls/libsqlite3.so.0
     24553:	  trying file=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/x86_64/x86_64/libsqlite3.so.0
     24553:	  trying file=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/x86_64/libsqlite3.so.0
     24553:	  trying file=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/x86_64/libsqlite3.so.0
     24553:	  trying file=/nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/libsqlite3.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/pkhrz7p41ly2lngj8ba7r8a32blx8q2s-sqlite-3.33.0/lib/libsqlite3.so.0
     24553:	
     24553:	
     24553:	calling init: /nix/store/8n056v7av0m9y55i60d74xlciciqq677-python3.8-apsw-3.33.0-r1/lib/python3.8/site-packages/apsw.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/lib-dynload/_csv.cpython-38-x86_64-linux-gnu.so
     24553:	
     24553:	
     24553:	calling init: /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/lib/calibre/calibre/plugins/3/progress_indicator.so
     24553:	
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/bqg8xfijzr2rs31m2sq8ckzwqwmsqz7n-poppler-utils-20.08.0/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/gsnewmark/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/gsnewmark/.cargo/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/gsnewmark/.emacs.d/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/gsnewmark/go/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/gsnewmark/.nix-profile/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/gsnewmark/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-egl.so"
Found metadata in lib /nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-generic.so"
Found metadata in lib /nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-generic.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland"
        ]
    },
    "archreq": 0,
    "className": "QWaylandIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-xcomposite-egl.so"
Found metadata in lib /nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-xcomposite-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-xcomposite-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-xcomposite-glx.so"
Found metadata in lib /nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-xcomposite-glx.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-glx"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeGlxPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-xcomposite-glx")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hmaq5b8hj3hk7xdgknj2h58qknrbxb23-qtdeclarative-5.14.2-bin/lib/qt-5.14.2/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/s7vbwk79awc5m0dpl13c8gyaik1l9h4q-qtsvg-5.14.2-bin/lib/qt-5.14.2/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqeglfs.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqeglfs.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "eglfs"
        ]
    },
    "archreq": 0,
    "className": "QEglFSIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("eglfs")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqlinuxfb.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqlinuxfb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "linuxfb"
        ]
    },
    "archreq": 0,
    "className": "QLinuxFbIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("linuxfb")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqminimal.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqminimal.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimal"
        ]
    },
    "archreq": 0,
    "className": "QMinimalIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("minimal")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqminimalegl.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqminimalegl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimalegl"
        ]
    },
    "archreq": 0,
    "className": "QMinimalEglIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("minimalegl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqoffscreen.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqoffscreen.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "offscreen"
        ]
    },
    "archreq": 0,
    "className": "QOffscreenIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("offscreen")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqvnc.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqvnc.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "vnc"
        ]
    },
    "archreq": 0,
    "className": "QVncIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("vnc")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "archreq": 0,
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/platforms" ...
     24553:	find library=libQt5XcbQpa.so.5 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/x86_64:/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64:/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64:/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls:/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/x86_64:/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64:/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64:/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/x86_64/libQt5XcbQpa.so.5
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/libQt5XcbQpa.so.5
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/libQt5XcbQpa.so.5
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/libQt5XcbQpa.so.5
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/x86_64/libQt5XcbQpa.so.5
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/libQt5XcbQpa.so.5
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/libQt5XcbQpa.so.5
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5
     24553:	
     24553:	find library=libfontconfig.so.1 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libfontconfig.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/tls/libfontconfig.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libfontconfig.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libfontconfig.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libfontconfig.so.1
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libfontconfig.so.1
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libfontconfig.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/tls/libfontconfig.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/x86_64/libfontconfig.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libfontconfig.so.1
     24553:	
     24553:	find library=libX11-xcb.so.1 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libX11-xcb.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libX11-xcb.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libX11-xcb.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libX11-xcb.so.1
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libX11-xcb.so.1
     24553:	
     24553:	find library=libxcb-xinput.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/tls/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/tls/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/tls/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/tls/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/tls/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/x86_64/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-xinput.so.0
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-xinput.so.0
     24553:	
     24553:	find library=libxcb-icccm.so.4 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-icccm.so.4
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-icccm.so.4
     24553:	
     24553:	find library=libxcb-image.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-image.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-image.so.0
     24553:	
     24553:	find library=libxcb-shm.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-shm.so.0
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-shm.so.0
     24553:	
     24553:	find library=libxcb-keysyms.so.1 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-keysyms.so.1
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-keysyms.so.1
     24553:	
     24553:	find library=libxcb-randr.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-randr.so.0
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-randr.so.0
     24553:	
     24553:	find library=libxcb-render-util.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-render-util.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-render-util.so.0
     24553:	
     24553:	find library=libxcb-render.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-render.so.0
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-render.so.0
     24553:	
     24553:	find library=libxcb-shape.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-shape.so.0
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-shape.so.0
     24553:	
     24553:	find library=libxcb-sync.so.1 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-sync.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-sync.so.1
     24553:	
     24553:	find library=libxcb-xfixes.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-xfixes.so.0
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-xfixes.so.0
     24553:	
     24553:	find library=libxcb-xinerama.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-xinerama.so.0
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-xinerama.so.0
     24553:	
     24553:	find library=libxcb-xkb.so.1 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libxcb-xkb.so.1
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-xkb.so.1
     24553:	
     24553:	find library=libSM.so.6 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libSM.so.6
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libSM.so.6
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libSM.so.6
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libSM.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libSM.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libSM.so.6
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libSM.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libSM.so.6
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libSM.so.6
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libSM.so.6
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libSM.so.6
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libSM.so.6
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libSM.so.6
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libSM.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/tls/libSM.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/libSM.so.6
     24553:	  trying file=/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/tls/libSM.so.6
     24553:	  trying file=/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/x86_64/libSM.so.6
     24553:	  trying file=/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib/libSM.so.6
     24553:	
     24553:	find library=libICE.so.6 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libICE.so.6
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libICE.so.6
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libICE.so.6
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libICE.so.6
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libICE.so.6
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libICE.so.6
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libICE.so.6
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libICE.so.6
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libICE.so.6
     24553:	  trying file=/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib/libICE.so.6
     24553:	  trying file=/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib/libICE.so.6
     24553:	  trying file=/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib/libICE.so.6
     24553:	  trying file=/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib/libICE.so.6
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libICE.so.6
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/libICE.so.6
     24553:	
     24553:	find library=libxkbcommon-x11.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxkbcommon-x11.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxkbcommon-x11.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxkbcommon-x11.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxkbcommon-x11.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxkbcommon-x11.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxkbcommon-x11.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxkbcommon-x11.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxkbcommon-x11.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxkbcommon-x11.so.0
     24553:	
     24553:	find library=libxkbcommon.so.0 [0]; searching
     24553:	 search path=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib:/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib:/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib:/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib:/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib:/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib:/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib:/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib:/nix/store/a7la7vp9hmifxvg5ry8my27r8x1ckrw5-xcb-util-wm-0.4.1/lib:/nix/store/3g9kh3iywyf46hq6y98nzhlr65y442dp-xcb-util-image-0.4.0/lib:/nix/store/y56azsnn55qxhzqdndcswn5ykqsl1fr6-xcb-util-keysyms-0.4.0/lib:/nix/store/wvl81lkpaxwi9j519q5y5iv4lnw5ym7s-xcb-util-renderutil-0.3.9/lib:/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/1bgz2byn9yfj4lk324ww4lz2yi272r31-libSM-1.2.3/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxkbcommon.so.0
     24553:	  trying file=/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libxkbcommon.so.0
     24553:	  trying file=/nix/store/acc72d5a2jsalp9cxl0jw22mz4qgyc6f-libGL-1.3.2/lib/libxkbcommon.so.0
     24553:	  trying file=/nix/store/2gci5q5yz717xycp444wyjxki4mbwwav-zlib-1.2.11/lib/libxkbcommon.so.0
     24553:	  trying file=/nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libxkbcommon.so.0
     24553:	  trying file=/nix/store/79hjq0j4bmxi3zpl1nhfafp0zpdzfpd1-libXext-1.3.4/lib/libxkbcommon.so.0
     24553:	  trying file=/nix/store/qfxm1a8npwv2x39ixmmq3bhs9rxwflhl-fontconfig-2.13.92-lib/lib/libxkbcommon.so.0
     24553:	  trying file=/nix/store/cf6bkv1xlrp0vjqrmv51zbydjris4sq6-freetype-2.10.2/lib/libxkbcommon.so.0
     24553:	  trying file=/nix/store/818lgfvnfqy17qc4p4nb89gfin2a2490-libxkbcommon-0.10.0/lib/libxkbcommon.so.0
     24553:	
     24553:	find library=libxcb-util.so.1 [0]; searching
     24553:	 search path=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib:/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/tls/x86_64/x86_64:/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/tls/x86_64:/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/tls/x86_64:/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/tls:/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/x86_64/x86_64:/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/x86_64:/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/x86_64:/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib		(RUNPATH from file /nix/store/liap55k4abd2sw7jfrnaigg1f2wphd03-libX11-1.6.8/lib/libX11.so.6)
     24553:	  trying file=/nix/store/80yrvnyxv8xs4dlxl46y844s7dcpflzx-libxcb-1.13.1/lib/libxcb-util.so.1
     24553:	  trying file=/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/tls/x86_64/x86_64/libxcb-util.so.1
     24553:	  trying file=/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/tls/x86_64/libxcb-util.so.1
     24553:	  trying file=/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/tls/x86_64/libxcb-util.so.1
     24553:	  trying file=/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/tls/libxcb-util.so.1
     24553:	  trying file=/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/x86_64/x86_64/libxcb-util.so.1
     24553:	  trying file=/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/x86_64/libxcb-util.so.1
     24553:	  trying file=/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/x86_64/libxcb-util.so.1
     24553:	  trying file=/nix/store/j5h7xf96mzfisjd54lkkgz02lqvgvmy6-xcb-util-0.4.0/lib/libxcb-util.so.1
     24553:	
     24553:	find library=libuuid.so.1 [0]; searching
     24553:	 search path=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib:/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/tls/x86_64/x86_64:/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/tls/x86_64:/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/tls/x86_64:/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/tls:/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/x86_64/x86_64:/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/x86_64:/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/x86_64:/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib		(RUNPATH from file /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so)
     24553:	  trying file=/nix/store/mycflrdglhfmn40aaxwsvaq1r3s3p6pi-libICE-1.0.10/lib/libuuid.so.1
     24553:	  trying file=/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/tls/x86_64/x86_64/libuuid.so.1
     24553:	  trying file=/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/tls/x86_64/libuuid.so.1
     24553:	  trying file=/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/tls/x86_64/libuuid.so.1
     24553:	  trying file=/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/tls/libuuid.so.1
     24553:	  trying file=/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/x86_64/x86_64/libuuid.so.1
     24553:	  trying file=/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/x86_64/libuuid.so.1
     24553:	  trying file=/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/x86_64/libuuid.so.1
     24553:	  trying file=/nix/store/fqrpf672irw3fg83rj252j83136zj8d8-util-linux-2.36/lib/libuuid.so.1
     24553:	
     24553:	/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5: error: symbol lookup error: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API (fatal)
Cannot load library /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so: (/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API)
QLibraryPrivate::loadPlugin failed on "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so: (/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

fish: 'QT_DEBUG_PLUGINS=1 LD_DEBUG=lib…' terminated by signal SIGABRT (Abort)
```
`qtbase` versions installed in my system:
```
gsnewmark@hyperion ~> nix-store -qR /run/current-system/sw | grep qtbase
/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0
/nix/store/2fc9id8s89mpcpi8l066kkzfbk8x7gi4-qtbase-5.15.0-bin
/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2
/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin
/nix/store/d7nslv5cfrfr537sbf50sck8y3a9glzb-qtbase-5.14.2-dev
/nix/store/4a8p9174yz7jj94qi1skl84khvmg04fi-qtbase-5.12.7
/nix/store/zqv7wypi1inivwklvl798sk2hnqrd4pp-qtbase-5.12.7-bin
```
`qtbase` versions used by Calibre:
```
gsnewmark@hyperion ~> nix-store -qR /nix/store/x86iqqw14gck3dw8rjx7x4ix1ixdx1zr-calibre-4.23.0/ | grep qtbase
/nix/store/mqhfvj1ifd82bh6msd7y7ikyfslglfmg-qtbase-5.15.0
/nix/store/p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2
/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin
```
**Notify maintainers**
@domenkozar @pSub @AndersonTorres

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.9, NixOS, 21.03pre243690.441a7da8080 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre243690.441a7da8080, nixpkgs-unstable-20.09pre239164.b78e08e981a"`
 - channels(gsnewmark): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: calibre
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98322
