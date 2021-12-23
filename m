From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: create symlinks for blas and lapack static archives
Date: Thu, 23 Dec 2021 04:35:57 +0000
Message-ID: <151049.c1000037488@nixpkgs.nixlore.dev>
In-Reply-To: <151049@nixpkgs.nixlore.dev>
References: <151049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151049#issuecomment-1000037488
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann 

The symlinks should still be created depending on the value of the `enableShared` or `enableStatic` options.

The `openblas` derivation has two options, `enabledShared` and `enableStatic`.  If `enableShared` is set to `true`, then the `.so` symlinks are created.  `enableShared` is set to `true` by default in the normal package set and in `pkgsMusl`:

```console
$ nix-build -A openblas
/nix/store/s9dkl0c4dkm4k4kra4594fpxw5hrdkwz-openblas-0.3.18
$ ls -l result/lib/
lrwxrwxrwx 1 root root       23 Jan  1  1970 libblas.so -> libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libblas.so.3 -> libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libcblas.so -> libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libcblas.so.3 -> libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapacke.so -> libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapacke.so.3 -> libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapack.so -> libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 liblapack.so.3 -> libopenblasp-r0.3.18.so
-r-xr-xr-x 1 root root 28426008 Jan  1  1970 libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libopenblas.so -> libopenblasp-r0.3.18.so
lrwxrwxrwx 1 root root       23 Jan  1  1970 libopenblas.so.0 -> libopenblasp-r0.3.18.so
```

The change in this PR makes it so that if `enableStatic` is set to `true`, then the symlinks for the `.a` files are created.  `enableStatic` is set to `true` by default in `pkgsStatic`:

```console
$ nix-build -A pkgsStatic.openblas
/nix/store/kp8p82rs7f07bp2gg0p4ai73b2isazsm-openblas-static-x86_64-unknown-linux-musl-0.3.18
$ ls -l result/lib/
lrwxrwxrwx 1 root root       22 Jan  1  1970 libblas.a -> libopenblasp-r0.3.18.a
lrwxrwxrwx 1 root root       22 Jan  1  1970 libcblas.a -> libopenblasp-r0.3.18.a
lrwxrwxrwx 1 root root       22 Jan  1  1970 liblapack.a -> libopenblasp-r0.3.18.a
lrwxrwxrwx 1 root root       22 Jan  1  1970 liblapacke.a -> libopenblasp-r0.3.18.a
lrwxrwxrwx 1 root root       22 Jan  1  1970 libopenblas.a -> libopenblasp-r0.3.18.a
-r--r--r-- 1 root root 50714566 Jan  1  1970 libopenblasp-r0.3.18.a
```

Before this PR, these symlinks for the `.a` files were not created.
