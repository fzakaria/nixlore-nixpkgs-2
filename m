From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: create symlinks for blas and lapack static archives
Date: Fri, 17 Dec 2021 05:40:07 +0000
Message-ID: <151049.c996452782@nixpkgs.nixlore.dev>
In-Reply-To: <151049@nixpkgs.nixlore.dev>
References: <151049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151049#issuecomment-996452782
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `openblasCompat` currently produces an output that looks like the following:

```console
$ nix build -f ./. openblasCompat
$ ls -l result/lib/
lrwxrwxrwx 1 root root       23 Jan  1  1970 libblas.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libblas.so.3 -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libcblas.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libcblas.so.3 -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapacke.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapacke.so.3 -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapack.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapack.so.3 -> libopenblasp-r0.3.17.so
-r-xr-xr-x 1 root root 27726424 Jan  1  1970 libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libopenblas.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libopenblas.so.0 -> libopenblasp-r0.3.17.so
```

You can see that there are a bunch of symlinks from things like `libblas.so` to `libopenblasp-r0.3.17.so`.

This PR changes the openblas derivation so that enabling `enableStatic` also creates these sort of symlinks to the `libopenblas.a` file.

```console
$ nix repl ./.
nix-repl> :b openblasCompat.override {enableStatic = true;}

This derivation produced the following outputs:
  dev -> /nix/store/1mx4l4ndh3cxld1dn8gz7ib994x4wxcb-openblas-0.3.17-dev
  out -> /nix/store/v8rvw144nqswzbcxihijq690h3d0ry94-openblas-0.3.17
$ ls -l /nix/store/v8rvw144nqswzbcxihijq690h3d0ry94-openblas-0.3.17/lib
lrwxrwxrwx 1 root root       22 Jan  1  1970 libblas.a -> libopenblasp-r0.3.17.a
lrwxrwxrwx 1 root root       23 Jan  1  1970 libblas.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libblas.so.3 -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       22 Jan  1  1970 libcblas.a -> libopenblasp-r0.3.17.a
lrwxrwxrwx 1 root root       23 Jan  1  1970 libcblas.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libcblas.so.3 -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       22 Jan  1  1970 liblapack.a -> libopenblasp-r0.3.17.a
lrwxrwxrwx 1 root root       22 Jan  1  1970 liblapacke.a -> libopenblasp-r0.3.17.a
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapacke.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapacke.so.3 -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapack.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapack.so.3 -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       22 Jan  1  1970 libopenblas.a -> libopenblasp-r0.3.17.a
-r--r--r-- 1 root root 48999478 Jan  1  1970 libopenblasp-r0.3.17.a
-r-xr-xr-x 1 root root 27726424 Jan  1  1970 libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libopenblas.so -> libopenblasp-r0.3.17.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libopenblas.so.0 -> libopenblasp-r0.3.17.so
```

You can see that there are now symlinks like `liblapack.a` and `libblas.a`.
