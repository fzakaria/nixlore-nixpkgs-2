From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblasCompat: 0.3.20 -> 0.3.21
Date: Sun, 21 Aug 2022 15:42:02 +0000
Message-ID: <186681.c1221569898@nixpkgs.nixlore.dev>
In-Reply-To: <186681@nixpkgs.nixlore.dev>
References: <186681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186681#issuecomment-1221569898
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opencv` definitely unhappy with this on linux x86_64:

```
/build/source/modules/core/src/hal_internal.cpp: In function 'int lapack_Cholesky(fptype*, size_t, int, fptype*, size_t, int, bool*)':
/build/source/modules/core/src/hal_internal.cpp:166:23: error: too few arguments to function 'void sposv_(const char*, const int*, const int*, float*, const int*, float*, const int*, int*, size_t)'
  166 |                 sposv_(L, &m, &n, (float*)a, &lda, (float*)b, &m, &lapackStatus);
      |                 ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/z1v4hjka01q5g1p4qli3xdms19gmg9zn-openblas-0.3.21-dev/include/lapack.h:11,
                 from /nix/store/z1v4hjka01q5g1p4qli3xdms19gmg9zn-openblas-0.3.21-dev/include/lapacke.h:36,
                 from /build/source/build/opencv_lapack.h:12,
                 from /build/source/modules/core/src/hal_internal.cpp:51:
/nix/store/z1v4hjka01q5g1p4qli3xdms19gmg9zn-openblas-0.3.21-dev/include/lapack.h:13002:41: note: declared here
13002 | #define LAPACK_sposv_base LAPACK_GLOBAL(sposv,SPOSV)
      |                                         ^~~~~
/nix/store/z1v4hjka01q5g1p4qli3xdms19gmg9zn-openblas-0.3.21-dev/include/lapacke_mangling.h:12:39: note: in definition of macro 'LAPACK_GLOBAL'
   12 | #define LAPACK_GLOBAL(lcname,UCNAME)  lcname##_
      |                                       ^~~~~~
/nix/store/z1v4hjka01q5g1p4qli3xdms19gmg9zn-openblas-0.3.21-dev/include/lapack.h:13003:6: note: in expansion of macro 'LAPACK_sposv_base'
13003 | void LAPACK_sposv_base(
      |      ^~~~~~~~~~~~~~~~~
```

...continues with more similar errors.
