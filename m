From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: add more wrappers
Date: Mon, 06 Feb 2023 01:06:17 +0000
Message-ID: <212678.c1418342460@nixpkgs.nixlore.dev>
In-Reply-To: <212678@nixpkgs.nixlore.dev>
References: <212678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212678#issuecomment-1418342460
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2cfe8451edf8be486db1af7d46b4e864f2c3c370 broke `pkgsMusl.libredirect`.

```
libredirect> test.c: In function ‘main’:
libredirect> test.c:70:18: error: storage size of ‘testsbx’ isn’t known
libredirect>    70 |     struct statx testsbx;
libredirect>       |                  ^~~~~~~
libredirect> In file included from test.c:1:
libredirect> test.c:93:12: warning: implicit declaration of function ‘statx’; did you mean ‘stat’? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
libredirect>    93 |     assert(statx(123, TESTPATH, 0, STATX_ALL, &testsbx) != -1);
libredirect>       |            ^~~~~
libredirect> test.c:93:36: error: ‘STATX_ALL’ undeclared (first use in this function)
libredirect>    93 |     assert(statx(123, TESTPATH, 0, STATX_ALL, &testsbx) != -1);
libredirect>       |                                    ^~~~~~~~~
libredirect> test.c:93:36: note: each undeclared identifier is reported only once for each function it appears in
libredirect> test.c:70:18: warning: unused variable ‘testsbx’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
libredirect>    70 |     struct statx testsbx;
libredirect>       |                  ^~~~~~~
```
