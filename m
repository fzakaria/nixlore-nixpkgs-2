From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdcxx5, gcc throws a segmentation fault on compilation.
Date: Sun, 24 Apr 2022 17:16:01 +0000
Message-ID: <170055.c1107881774@nixpkgs.nixlore.dev>
In-Reply-To: <170055@nixpkgs.nixlore.dev>
References: <170055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170055#issuecomment-1107881774
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal example (`cdefs.h`):
```c
#define __glibc_has_attribute(attr) __has_attribute(attr)
#if __glibc_has_attribute(__deprecated__)
#endif
```
Crash:
```
LANG=C gcc -E cdefs.h -Wtraditional -nostdinc
# 0 "cdefs.h"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "cdefs.h"
cdefs.h:1: internal compiler error: Segmentation fault
    1 | #define __glibc_has_attribute(attr) __has_attribute(attr)
      |
0x15a1667 internal_error(char const*, ...)
        ???:0
0x15ce7d4 cpp_sys_macro_p(cpp_reader*)
        ???:0
```
