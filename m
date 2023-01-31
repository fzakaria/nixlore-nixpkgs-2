From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 31 Jan 2023 23:53:45 +0000
Message-ID: <209870.c1411231385@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411231385
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should we also patch GCC 12 if #206907 is merged?
>
> That can't be known until #206907 is rebased for merging.
>
> Since it hasn't been rebased yet its merge is clearly not imminent.
```
In file included from ../../gcc-12.2.0/gcc/ggc-common.cc:25:
../../gcc-12.2.0/gcc/ggc-common.cc: In function 'void report_heap_memory_use()':
../../gcc-12.2.0/gcc/ggc-common.cc:1277:23: error: 'mallinfo2' was not declared in this scope; did you mean 'mallinfo'?
 1277 |   #define MALLINFO_FN mallinfo2
      |                       ^~~~~~~~~
../../gcc-12.2.0/gcc/system.h:1271:26: note: in definition of macro 'SIZE_SCALE'
 1271 | #define SIZE_SCALE(x) (((x) < 10 * ONE_K \
      |                          ^
../../gcc-12.2.0/gcc/ggc-common.cc:1283:14: note: in expansion of macro 'SIZE_AMOUNT'
 1283 |              SIZE_AMOUNT (MALLINFO_FN ().arena));
      |              ^~~~~~~~~~~
../../gcc-12.2.0/gcc/ggc-common.cc:1283:27: note: in expansion of macro 'MALLINFO_FN'
 1283 |              SIZE_AMOUNT (MALLINFO_FN ().arena));
      |                           ^~~~~~~~~~~
```
