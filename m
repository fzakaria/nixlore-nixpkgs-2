From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-support/cc-wrapper:_pass_in_non-existent_?= =?utf-8?q?--sysroot=3D_to_untangle=E2=80=A6?=
Date: Thu, 26 Jan 2023 23:47:02 +0000
Message-ID: <210004.c1405822512@nixpkgs.nixlore.dev>
In-Reply-To: <210004@nixpkgs.nixlore.dev>
References: <210004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210004#issuecomment-1405822512
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds plausible. The failure is not outright obvious:
```
  HOSTCC  tools/bmp_logo
  HOSTCC  tools/gdb/gdbsend.o
In file included from ././include/compiler.h:23,
                 from <command-line>:
include/errno.h:28:22: error: missing binary operator before token "("
   28 | #if CONFIG_IS_ENABLED(ERRNO_STR)
      |                      ^
In file included from include/stdlib.h:9,
                 from ././include/compiler.h:24,
                 from <command-line>:
include/malloc.h:886:22: error: missing binary operator before token "("
  886 | #if CONFIG_IS_ENABLED(SYS_MALLOC_SIMPLE)
      |                      ^
include/malloc.h:984:8: error: unknown type name 'ulong'
  984 | extern ulong mem_malloc_start;
      |        ^~~~~
```
Looking.
