From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duti: Does not compile on macOS Big Sur - update available
Date: Thu, 03 Dec 2020 04:59:11 +0000
Message-ID: <105751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105751
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `legacyPackages.x86_64-darwin.duti`

current version: 1.5.4pre (rev `7dbcae86f99fedef5a6c4311f032a0f1ca0539cc`)
desired version: 1.5.5pre (needs at least https://github.com/moretension/duti/commit/e75d439bb0c077818669fdddabbe84492200c2df)

###### Notify maintainers

maintainers: @matthewbauer

###### Note for maintainers

The current version of duti fails to compile with:

 Compilation error with current version
```
builder for '/nix/store/2426kj8a1b74h50qgwn1m2nw1fikwf7h-duti-1.5.4pre.drv' failed with exit code 1; last 10 log lines:
  checking whether we are cross compiling... no
  checking for suffix of object files... o
  checking whether we are using the GNU C compiler... yes
  checking whether clang accepts -g... yes
  checking for clang option to accept ISO C89... none needed
  checking for a BSD-compatible install... /nix/store/nx7ppsj5gimsar4v1hxzsbzyvyl1w5js-coreutils-8.32/bin/install -c
  checking build system type... i386-apple-darwin20.1.0
  checking host system type... i386-apple-darwin20.1.0
  checking target system type... i386-apple-darwin20.1.0
  checking which SDK to use... configure: error: darwin20.1.0 is not a supported system
```
Naively upgrading to the version linked above fails too, I believe that's because the SDK is too old (it uses 10.12.16?):

 Compilation error with new version
```
duti> unpacking sources
duti> unpacking source archive /nix/store/7272y6l0pvqv0sibn3m3fmgi3gkwbcx2-source
duti> source root is source
duti> patching sources
duti> autoreconfPhase
duti> autoreconf: Entering directory `.'
duti> autoreconf: configure.ac: not using Gettext
duti> autoreconf: configure.ac: not using aclocal
duti> autoreconf: configure.ac: tracing
duti> autoreconf: configure.ac: not using Libtool
duti> autoreconf: running: /nix/store/q7y6crx0id4061w6j2hnaaab45lag376-autoconf-2.69/bin/autoconf --force
duti> autoreconf: configure.ac: not using Autoheader
duti> autoreconf: configure.ac: not using Automake
duti> autoreconf: Leaving directory `.'
duti> configuring
duti> configure flags: --prefix=/nix/store/7xpxshf37d19axh7v1np2600yzg0xmsd-duti-1.5.5pre --with-macosx-sdk=/homeless-shelter
duti> checking for gawk... gawk
duti> checking for gcc... clang
duti> checking whether the C compiler works... yes
duti> checking for C compiler default output file name... a.out
duti> checking for suffix of executables...
duti> checking whether we are cross compiling... no
duti> checking for suffix of object files... o
duti> checking whether we are using the GNU C compiler... yes
duti> checking whether clang accepts -g... yes
duti> checking for clang option to accept ISO C89... none needed
duti> checking for a BSD-compatible install... /nix/store/c3a1zip68rr57sivvdlqczj3r7ybj1rl-coreutils-8.32/bin/install -c
duti> checking build system type... i386-apple-darwin20.1.0
duti> checking host system type... i386-apple-darwin20.1.0
duti> checking target system type... i386-apple-darwin20.1.0
duti> checking which SDK to use... /homeless-shelter
duti> checking Mac OS X deployment target... 10.16
duti> checking for strlcpy... yes
duti> configure: creating ./config.status
duti> config.status: creating Makefile
duti> config.status: creating version.c
duti> building
duti> build flags: SHELL=/nix/store/8r6qgv5ihwkwwa4r4ydjjb0h3hk4viwi-bash-4.4-p23/bin/bash
duti> clang -isysroot /homeless-shelter -arch x86_64 -arch arm64 -mmacosx-version-min=10.16 -Wall -Wmissing-prototypes -g -O2 -c ./version.c
duti> clang-7: warning: no such sysroot directory: '/homeless-shelter' [-Wmissing-sysroot]
duti> clang-7: warning: no such sysroot directory: '/homeless-shelter' [-Wmissing-sysroot]
duti> clang -isysroot /homeless-shelter -arch x86_64 -arch arm64 -mmacosx-version-min=10.16 -Wall -Wmissing-prototypes -g -O2 -c ./util.c
duti> clang-7: warning: no such sysroot directory: '/homeless-shelter' [-Wmissing-sysroot]
duti> clang-7: warning: no such sysroot directory: '/homeless-shelter' [-Wmissing-sysroot]
duti> In file included from ./util.c:1:
duti> In file included from /nix/store/nzq9n9sm12l4fbj72pplbf9973mi32s1-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:16:
duti> In file included from /nix/store/p0946l8cx9jkfm7986mrzgsfxbbw3inb-Libsystem-osx-10.12.6/include/sys/types.h:75:
duti> /nix/store/p0946l8cx9jkfm7986mrzgsfxbbw3inb-Libsystem-osx-10.12.6/include/sys/cdefs.h:761:2: error: Unsupported architecture
duti> #error Unsupported architecture
duti>  ^
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105751
