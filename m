From: "akien-mga" <akien-mga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libXi pkg-config does not include xorg.libXfixes cflags
Date: Tue, 28 Feb 2023 09:11:06 +0000
Message-ID: <172748.c1447824239@nixpkgs.nixlore.dev>
In-Reply-To: <172748@nixpkgs.nixlore.dev>
References: <172748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172748#issuecomment-1447824239
X-GitHub-Login: akien-mga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, on Linux distros using the standard `/usr/include` path as default include path, the upstream X11 pkgconfig file is sufficient (example from Mageia):
```
$ cat /usr/include/X11/extensions/XInput2.h | grep Xfixes
#include <X11/extensions/Xfixes.h> /* PointerBarrier */
$ ls /usr/include/X11/extensions/Xfixes.h 
/usr/include/X11/extensions/Xfixes.h
```
```
$ cat /usr/lib64/pkgconfig/xi.pc 
prefix=/usr
exec_prefix=/usr
libdir=/usr/lib64
includedir=/usr/include

Name: Xi
Description: X Input Extension Library
Version: 1.8
Requires: inputproto
Requires.private: x11 xext xfixes
Cflags: -I${includedir}
Libs: -L${libdir} -lXi
```
A project using Xinput2 like Godot does, and parsing `pkg-config --cflags --libs xi`, will properly get `-I/usr/include` added which resolves `<X11/extensions/Xfixes.h>` fine.

And Mageia's package that provides Xinput2 does properly depend on Xfixes:
```
$ urpmq --requires lib64xi-devel
devel(libX11(64bit))
devel(libXext(64bit))
lib64xi6[== 1.8-2.mga9]
pkgconfig
pkgconfig(inputproto)
pkgconfig(x11)
pkgconfig(xext)
pkgconfig(xfixes)
```
So likewise, Nix's libXi should require libXfixes, and its pkgconfig file should be amended to point to the include path prefix for libXfixes so that the cross-dependency can be resolved.
