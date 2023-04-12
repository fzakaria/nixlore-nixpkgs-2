From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: global use of stdenv adapter withCFlags is broken
Date: Wed, 12 Apr 2023 12:31:11 +0000
Message-ID: <225740.c1505193689@nixpkgs.nixlore.dev>
In-Reply-To: <225740@nixpkgs.nixlore.dev>
References: <225740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225740#issuecomment-1505193689
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks for working on this!
I am still kinda sure that there is something broken with the adapter.

When doing 

```nix
  nixpkgs.config.replaceStdenv = {pkgs}: pkgs.withCFlags [] pkgs.stdenv;
```
which should basically be a no-op operation (as we attach nothing to the CFLAGS) i get the following build error

```console
nom build .#nixosConfigurations.pointalpha-vm.pkgs.http-parser
this derivation will be built:
  /nix/store/ac723y6cgkkrgnvlzkr89zmgi1m5za0i-http-parser-2.9.4.drv
http-parser> building '/nix/store/ac723y6cgkkrgnvlzkr89zmgi1m5za0i-http-parser-2.9.4.drv'
http-parser> unpacking sources
http-parser> unpacking source archive /nix/store/wcb9v9vr6fymrjvag8krhlw5ljgg449z-source
http-parser> source root is source
http-parser> patching sources
http-parser> applying patch /nix/store/x3rg29m48h5lkn200mysqz3kr8vq7rz8-build-shared.patch
http-parser> patching file http_parser.gyp
http-parser> configuring
http-parser> no configure script, doing nothing
http-parser> building
http-parser> build flags: SHELL=/nix/store/pcka256zhqr9c74aiicnpgpl10vrs844-bash-5.2-p15/bin/bash DESTDIR= PREFIX=\$\(out\) library
http-parser> gcc -I. -DHTTP_PARSER_STRICT=0  -Wall -Wextra -Werror -O3  -fPIC -c http_parser.c -o libhttp_parser.o
http-parser> gcc  -shared -Wl,-soname=libhttp_parser.so.2.9 -o libhttp_parser.so.2.9.4 libhttp_parser.o
http-parser> running tests
http-parser> check flags: SHELL=/nix/store/pcka256zhqr9c74aiicnpgpl10vrs844-bash-5.2-p15/bin/bash DESTDIR= PREFIX=\$\(out\) VERBOSE=y test
http-parser> gcc -I. -DHTTP_PARSER_STRICT=1  -Wall -Wextra -Werror -O0 -g  -c http_parser.c -o http_parser_g.o
http-parser> In file included from /nix/store/0jhak7ml568zsi58ycqvklc3mi9wyn90-glibc-2.35-224-dev/include/bits/libc-header-start.h:33,
http-parser>                  from /nix/store/0jhak7ml568zsi58ycqvklc3mi9wyn90-glibc-2.35-224-dev/include/stdint.h:26,
http-parser>                  from /nix/store/x7kr9xcz828mcgz5m123wsfhmp93xl3p-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include/stdint.h:9,
http-parser>                  from http_parser.h:45,
http-parser>                  from http_parser.c:21:
http-parser> /nix/store/0jhak7ml568zsi58ycqvklc3mi9wyn90-glibc-2.35-224-dev/include/features.h:412:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
http-parser>   412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
http-parser>       |    ^~~~~~~
http-parser> cc1: all warnings being treated as errors
http-parser> make: *** [Makefile:86: http_parser_g.o] Error 1
error: builder for '/nix/store/ac723y6cgkkrgnvlzkr89zmgi1m5za0i-http-parser-2.9.4.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from /nix/store/0jhak7ml568zsi58ycqvklc3mi9wyn90-glibc-2.35-224-dev/include/bits/libc-header-start.h:33,
       >                  from /nix/store/0jhak7ml568zsi58ycqvklc3mi9wyn90-glibc-2.35-224-dev/include/stdint.h:26,
       >                  from /nix/store/x7kr9xcz828mcgz5m123wsfhmp93xl3p-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include/stdint.h:9,
       >                  from http_parser.h:45,
       >                  from http_parser.c:21:
       > /nix/store/0jhak7ml568zsi58ycqvklc3mi9wyn90-glibc-2.35-224-dev/include/features.h:412:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
       >   412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
       >       |    ^~~~~~~
       > cc1: all warnings being treated as errors
       > make: *** [Makefile:86: http_parser_g.o] Error 1
       For full logs, run 'nix log /nix/store/ac723y6cgkkrgnvlzkr89zmgi1m5za0i-http-parser-2.9.4.drv'.

```

When i remove the adapter it builds fine.

http-parser itself does define some [NIX_CFLAGS_COMPILE](https://github.com/NixOS/nixpkgs/blob/7486a74d9f5c3581c2db0e186d4763ff3a4ae782/pkgs/development/libraries/http-parser/default.nix#L14) by itself. 

So it looks like that we are now removing the package CFLAGS.

If it helps for testing there is a "minimal" version of my desktop here: 

https://github.com/Shawn8901/nix-configuration/tree/main/machines/pointalpha-vm 

i can also provide a server minimal example if that helps.
