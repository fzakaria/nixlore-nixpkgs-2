From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.28 -> 0.29
Date: Tue, 18 Apr 2023 17:17:04 +0000
Message-ID: <226492.c1513533812@nixpkgs.nixlore.dev>
In-Reply-To: <226492@nixpkgs.nixlore.dev>
References: <226492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226492#issuecomment-1513533812
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update of iverilog should fix the failure but I haven't managed to compile it on Linux yet:
```
unpacking sources
unpacking source archive /nix/store/gpqc0wmxjlxkm6famlw0nwqq0s4yx4va-source
source root is source
patching sources
configuring
Autoconf in root...
Precompiling lexor_keyword.gperf
Precompiling vhdlpp/lexor_keyword.gperf
configure flags: --prefix=/nix/store/1vy32089vw0jbc6cdx2mw8h3ww8rhaa3-iverilog-12.0
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking how to run the C preprocessor... gcc -E
checking for x86_64-unknown-linux-gnu-gcc... x86_64-unknown-linux-gnu-gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether x86_64-unknown-linux-gnu-gcc accepts -g... yes
checking for x86_64-unknown-linux-gnu-gcc option to enable C11 features... (cached) none needed
checking whether the C compiler works... no
configure: error: in `/build/source':
configure: error: C compiler cannot create executables
See `config.log' for more details
```
The relevant part of config.log:
```
configure:5197: checking whether the C compiler works
configure:5219: x86_64-unknown-linux-gnu-gcc -g -O2   conftest.c  >&5
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: cannot find crti.o: No such file or directory
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: cannot find -lgcc_s: No such file or directory
collect2: error: ld returned 1 exit status
configure:5223: $? = 1
configure:5263: result: no
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME ""
| #define PACKAGE_TARNAME ""
| #define PACKAGE_VERSION ""
| #define PACKAGE_STRING ""
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| /* end confdefs.h.  */
| 
| int
| main (void)
| {
| 
|   ;
|   return 0;
| }
configure:5268: error: in `/build/source':
configure:5270: error: C compiler cannot create executables
See `config.log' for more details
```

I don't know how to fix this. If anyone has any idea why this isn't working, please tell me.
