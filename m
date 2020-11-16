From: "supersven" <supersven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIPS cross GCC fails to build
Date: Mon, 16 Nov 2020 12:03:30 +0000
Message-ID: <103959.c727936403@nixpkgs.nixlore.dev>
In-Reply-To: <103959@nixpkgs.nixlore.dev>
References: <103959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103959#issuecomment-727936403
X-GitHub-Login: supersven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happens with a newer `binutils` version 🤔 

```
...
configure:3513: $? = 1
configure:3529: /build/build/./gcc/xgcc -B/build/build/./gcc/     -o conftest    conftest.c  >&5
/nix/store/cwgjw9fcwcman046yznvnmnvfscsnx5v-mipsel-unknown-linux-gnu-binutils-wrapper-2.35.1/bin/mipsel-unknown-linux-gnu-as: unrecognized option '-mloongson-mmi'
configure:3532: $? = 1
configure:3745: checking for suffix of object files
configure:3767: /build/build/./gcc/xgcc -B/build/build/./gcc/     -c   conftest.c >&5
/nix/store/cwgjw9fcwcman046yznvnmnvfscsnx5v-mipsel-unknown-linux-gnu-binutils-wrapper-2.35.1/bin/mipsel-unknown-linux-gnu-as: unrecognized option '-mloongson-mmi'
configure:3771: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "GNU C Runtime Library"
| #define PACKAGE_TARNAME "libgcc"
| #define PACKAGE_VERSION "1.0"
| #define PACKAGE_STRING "GNU C Runtime Library 1.0"
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL "http://www.gnu.org/software/libgcc/"
| /* end confdefs.h.  */
| 
| int
| main ()
| {
| 
|   ;
|   return 0;
| }
configure:3785: error: in `/build/build/mipsel-unknown-linux-gnu/libgcc':
configure:3787: error: cannot compute suffix of object files: cannot compile
See `config.log' for more details
...
```
(`nix-build-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.3.0.drv-3/build/mipsel-unknown-linux-gnu/libgcc/config.log`)
