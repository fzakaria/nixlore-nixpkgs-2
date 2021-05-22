From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: allow to build position-independent static executable
Date: Sat, 22 May 2021 09:21:16 +0000
Message-ID: <123989.c846380692@nixpkgs.nixlore.dev>
In-Reply-To: <123989@nixpkgs.nixlore.dev>
References: <123989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123989#issuecomment-846380692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also @Ericson2314 claims static-pie support, it is not quite true yet: https://news.ycombinator.com/item?id=23657020
Not sure if glibc support is incomplete but I still cannot create a simple static application with it:
```c
#include <stdio.h>

int main() {
    printf("main: %p\n", main);
    return 0;
}
```
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "env";
  nativeBuildInputs = [
    bashInteractive
  ];
  buildInputs = [
    glibc.static
  ];
}
```
```console
$ gcc -static-pie -o main main.c
$ gdb ./main
Reading symbols from ./main...
(gdb) r
Starting program: /tmp/tmp.kSRlP5T372/solo5/main

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7f5115c in __dcigettext ()
(gdb) bt
#0  0x00007ffff7f5115c in __dcigettext ()
#1  0x00007ffff7f502ce in __assert_fail ()
#2  0x00007ffff7f90415 in _dl_relocate_static_pie ()
#3  0x00007ffff7f4f3b8 in __libc_start_main ()
#4  0x00007ffff7f4ee1a in _start () at ../sysdeps/x86_64/start.S:120
```
