From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmap: 7.93 -> 7.94
Date: Sun, 25 Jun 2023 19:55:12 +0000
Message-ID: <238960.c1606244353@nixpkgs.nixlore.dev>
In-Reply-To: <238960@nixpkgs.nixlore.dev>
References: <238960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238960#issuecomment-1606244353
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks cross compilation:
```sh
$ git show ddf2d4e8ea0109225caaea58c5e666a38c492279
nmap: 7.93 -> 7.94
$ git checkout ddf2d4e8ea0109225caaea58c5e666a38c492279~1
$ nix build '.#pkgsCross.aarch64-multiplatform.nmap'
<success>
$ git checkout ddf2d4e8ea0109225caaea58c5e666a38c492279
$ nix build '.#pkgsCross.aarch64-multiplatform.nmap'
...
make[1]: Leaving directory '/build/nmap-7.94/libnetutil'
aarch64-unknown-linux-gnu-g++ -c -I./liblinear -I./liblua -I/nix/store/b6dc0lljn4lkylyrv3mj8z4bfslafxj1-lua-aarch64-unknown-linux-gnu-5.3.6/include -I./libdnet-stripped/include -I./libz  -I./nbase -I./nsock/include -DHAVE_CONFIG_H -DNMAP_PLATFORM=\"aarch64-unknown-linux-gnu\" -DNMAPDATADIR=\"/nix/store/885x4inw6hqnxwmyzanp5cyh9gs9cdiq-nmap-aarch64-unknown-linux-gnu-7.94/share/nmap\" -D_FORTIFY_SOURCE=2 -g -O2 -Wall -fno-strict-aliasing   TargetGroup.cc -o TargetGroup.o
aarch64-unknown-linux-gnu-gcc -O2 -Wall -Wextra -DLUA_COMPAT_5_3  -g -O2 -Wall   -DLUA_USE_POSIX -DLUA_USE_DLOPEN   -c -o linit.o linit.c
aarch64-unknown-linux-gnu-ar liblua.a lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o lmem.o lobject.o lopcodes.o lparser.o lstate.o lstring.o ltable.o ltm.o lundump.o lvm.o lzio.o lauxlib.o lbaselib.o lcorolib.o ldblib.o liolib.o lmathlib.o loadlib.o loslib.o lstrlib.o ltablib.o lutf8lib.o linit.o 
aarch64-unknown-linux-gnu-ar: libdeps specified more than once
make[1]: *** [Makefile:60: liblua.a] Error 1
make[1]: Leaving directory '/build/nmap-7.94/liblua'
make: *** [Makefile:166: build-lua] Error 2
make: *** Waiting for unfinished jobs....
```
