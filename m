From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas-reference: 3.8.0 -> 3.10.0
Date: Sat, 03 Jul 2021 18:32:32 +0000
Message-ID: <129060.c873450787@nixpkgs.nixlore.dev>
In-Reply-To: <129060@nixpkgs.nixlore.dev>
References: <129060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129060#issuecomment-873450787
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Looks like it might be a static library.

```
$ file /nix/store/j45979wqj7fngbxm2l692sqlh86r5x4q-blas-3.10.0/lib/libblas.so.3.10.0
/nix/store/j45979wqj7fngbxm2l692sqlh86r5x4q-blas-3.10.0/lib/libblas.so.3.10.0: current ar archive random library

$ ls -l /nix/store/j45979wqj7fngbxm2l692sqlh86r5x4q-blas-3.10.0/lib
total 1872
-rwxr-xr-x  1 _nixbld1  nixbld  478856  3 Jul 19:27 libblas.a
lrwxr-xr-x  1 _nixbld1  nixbld      17  3 Jul 19:27 libblas.so -> libblas.so.3.10.0
lrwxr-xr-x  1 _nixbld1  nixbld      17  3 Jul 19:27 libblas.so.3 -> libblas.so.3.10.0
-rwxr-xr-x  1 _nixbld1  nixbld  478856  3 Jul 19:27 libblas.so.3.10.0
drwxr-xr-x  3 _nixbld1  nixbld      96  3 Jul 19:27 pkgconfig
```

Note the identical length of `libblas.so.3.10.0` and `libblas.a` (sure enough the files are identical).
