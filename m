From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: FreeFileSync
Date: Fri, 16 Sep 2022 20:46:59 +0000
Message-ID: <191122.c1249796933@nixpkgs.nixlore.dev>
In-Reply-To: <191122@nixpkgs.nixlore.dev>
References: <191122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191122#issuecomment-1249796933
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
g++ -std=c++2b -pipe -DWXINTL_NO_GETTEXT_MACRO -I../.. -I../../zenXml -include "zen/i18n.h" -include "zen/warn_static.h" -Wall -Wfatal-errors -Wmissing-include-dirs -Wswitch-enum -Wcast-align -Wnon-virtual-dtor -Wno-unused-function -Wshadow -Wno-maybe-uninitialized -O3 -DNDEBUG `wx-config --cxxflags --debug=no` -pthread `pkg-config --cflags openssl` `pkg-config --cflags libcurl` `pkg-config --cflags libssh2` `pkg-config --cflags gtk+-2.0` -isystem/usr/include/gtk-2.0 -c application.cpp -o /build/FreeFileSync__Make/ffs/src/application.cpp.o
cc1plus: warning: /usr/include/gtk-2.0: No such file or directory [-Wmissing-include-dirs]
In file included from ui/file_grid_attr.h:12,
                 from config.h:14,
                 from application.h:13,
                 from application.cpp:7:
../../wx+/dc.h:15:10: fatal error: wx/bmpbndl.h: No such file or directory
   15 | #include <wx/bmpbndl.h>
      |          ^~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:124: /build/FreeFileSync__Make/ffs/src/application.cpp.o] Error 1
```
Note that bmpbndl.h is available since wxGTK [3.1.6](https://docs.wxwidgets.org/trunk/bmpbndl_8h.html), while we only have 3.1.5 in nixpkgs. Ping #190946.
