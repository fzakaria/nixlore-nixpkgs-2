From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: add readline support
Date: Tue, 29 Dec 2020 16:53:05 +0000
Message-ID: <107885.c752156881@nixpkgs.nixlore.dev>
In-Reply-To: <107885@nixpkgs.nixlore.dev>
References: <107885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107885#issuecomment-752156881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107885` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- lua5_4
- lua5_4_compat
```
clang -DLUA_USE_LINUX -O2 -fPIC -DLUA_USE_READLINE=1   -c -o luac.o luac.c                                                                                                                  clang -o luac -lreadline luac.o liblua.a -lm -lreadline                                                                                                                                     clang -shared -ldl -Wl,-soname,liblua.so.5.4 -o liblua.so.5.4.2 lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o lmem.o lobject.o lopcodes.o lparser.o lstate.o lstring.o ltable.o ltm.o lundump.o lvm.o lzio.o lauxlib.o lbaselib.o lcorolib.o ldblib.o liolib.o lmathlib.o loadlib.o loslib.o lstrlib.o ltablib.o lutf8lib.o linit.o -lm                           ld: unknown option: -soname                                                                                                                                                                 clang-7: error: linker command failed with exit code 1 (use -v to see invocation)                                                                                                           make[2]: *** [Makefile:65: liblua.so] Error 1                                                                                                                                               make[2]: Leaving directory '/private/tmp/nix-build-lua-5.4.2.drv-0/lua-5.4.2/src'                                                                                                           make[1]: *** [Makefile:134: macosx] Error 2                                                                                                                                                 make[1]: Leaving directory '/private/tmp/nix-build-lua-5.4.2.drv-0/lua-5.4.2/src'                                                                                                           make: *** [Makefile:55: macosx] Error 2
```
