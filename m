From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 29 Jan 2023 22:06:24 +0000
Message-ID: <209870.r1274306564@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#pullrequestreview-1274306564
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

GCC doesn't build on x86_64-linux, whereas it does without this PR (see #213454):
```
In file included from ../../gcc-11.3.0/gcc/ggc-common.c:25:
../../gcc-11.3.0/gcc/ggc-common.c: In function 'void report_heap_memory_use()':
../../gcc-11.3.0/gcc/ggc-common.c:1018:23: error: 'mallinfo2' was not declared in this scope; did you mean 'mallinfo'?
 1018 |   #define MALLINFO_FN mallinfo2
      |                       ^~~~~~~~~
../../gcc-11.3.0/gcc/system.h:1262:26: note: in definition of macro 'SIZE_SCALE'
 1262 | #define SIZE_SCALE(x) (((x) < 10 * ONE_K \
      |                          ^
../../gcc-11.3.0/gcc/ggc-common.c:1024:14: note: in expansion of macro 'SIZE_AMOUNT'
 1024 |              SIZE_AMOUNT (MALLINFO_FN ().arena));
      |              ^~~~~~~~~~~
../../gcc-11.3.0/gcc/ggc-common.c:1024:27: note: in expansion of macro 'MALLINFO_FN'
 1024 |              SIZE_AMOUNT (MALLINFO_FN ().arena));
      |                           ^~~~~~~~~~~
make[2]: *** [Makefile:1135: ggc-common.o] Error 1
```
