From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mathematica 12.1.1 is broken
Date: Thu, 27 Aug 2020 19:13:01 +0000
Message-ID: <96490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96490
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e1f177fab25841f6f94bc55c04b5af43ce6b9 added Mathematica 12.1.1, but it seems broken:

```
$ Mathematica
Qt issued a fatal error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: linuxfb, minimal, offscreen, vnc, xcb.


Qt tried to load plugins from:
/nix/store/cz14kc2363fv561h4hsrgb7j3spsqwaq-mathematica-12.1.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
/nix/store/cz14kc2363fv561h4hsrgb7j3spsqwaq-mathematica-12.1.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64

Mathematica was installed in /nix/store/cz14kc2363fv561h4hsrgb7j3spsqwaq-mathematica-12.1.1/libexec/Mathematica
/home/travis/.nix-profile/bin/Mathematica: line 139: 24654 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"
```

Indeed something is wrong with how the vendored Qt 5 is being patchelf'd:

```
[travis@stgmachine:/nix/store/cz14kc2363fv561h4hsrgb7j3spsqwaq-mathematica-12.1.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib]$ ls
libQt5Core.so.5  libQt5DBus.so.5  libQt5Gui.so.5  libQt5Network.so.5  libQt5OpenGL.so.5  libQt5PrintSupport.so.5  libQt5Widgets.so.5  libQt5XcbQpa.so.5  libQt5Xml.so.5

[travis@stgmachine:/nix/store/cz14kc2363fv561h4hsrgb7j3spsqwaq-mathematica-12.1.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib]$ ldd libQt5Gui.so.5
	linux-vdso.so.1 (0x00007ffc387c5000)
	libQt5Core.so.5 => not found
	libpthread.so.0 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libpthread.so.0 (0x00007f47e76a7000)
	libGL.so.1 => /nix/store/zqa918mrj49br5mjzhv8p346m2bd51cr-libGL-1.3.2/lib/libGL.so.1 (0x00007f47e7619000)
	libstdc++.so.6 => /nix/store/92ypl8ig7n2kwnm7s9anna1l3rs023gz-gcc-9.3.0-lib/lib/libstdc++.so.6 (0x00007f47e7438000)
	libm.so.6 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libm.so.6 (0x00007f47e72f7000)
	libgcc_s.so.1 => /nix/store/92ypl8ig7n2kwnm7s9anna1l3rs023gz-gcc-9.3.0-lib/lib/libgcc_s.so.1 (0x00007f47e72db000)
	libc.so.6 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libc.so.6 (0x00007f47e711c000)
	/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f47e7d51000)
	libGLX.so.0 => /nix/store/whl0y1cin85cmn4apbcxpva37kpfk8qp-libglvnd-1.3.2/lib/libGLX.so.0 (0x00007f47e70e8000)
	libX11.so.6 => /nix/store/gwpvind68r3rb6i4aha59yfr4ygwjh00-libX11-1.6.8/lib/libX11.so.6 (0x00007f47e6fa4000)
	libXext.so.6 => /nix/store/p5kqm5w7hc0rw6dx7ay1dl8f5ai23q4d-libXext-1.3.4/lib/libXext.so.6 (0x00007f47e6f8f000)
	libGLdispatch.so.0 => /nix/store/whl0y1cin85cmn4apbcxpva37kpfk8qp-libglvnd-1.3.2/lib/libGLdispatch.so.0 (0x00007f47e6ed4000)
	libdl.so.2 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libdl.so.2 (0x00007f47e6ecf000)
	libxcb.so.1 => /nix/store/23rjvwcp7i9xjddp7fwpizncp50klcsj-libxcb-1.13.1/lib/libxcb.so.1 (0x00007f47e6ea4000)
	libXau.so.6 => /nix/store/ycxdn0q7rd15rlqg0aldm5qbf1jvzq21-libXau-1.0.9/lib/libXau.so.6 (0x00007f47e6e9f000)
	libXdmcp.so.6 => /nix/store/2a9y69dp0f7mipa5wm7x4crzq3d33gda-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007f47e6e95000)
```

But it's not clear to me why this works fine for version 12.1.0 and not 12.1.1...

CC @hmenke

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96490
