From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Adding MKL support
Date: Tue, 17 Jan 2023 02:33:23 +0000
Message-ID: <210977.c1384761736@nixpkgs.nixlore.dev>
In-Reply-To: <210977@nixpkgs.nixlore.dev>
References: <210977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210977#issuecomment-1384761736
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a shell with the overlay, but R doesn't pick up MKL's BLAS:
```
[nix-shell:~/rMklTest]$ ldd /nix/store/qspqpf4d41dcbgdqdcqqpljgpa50i355-R-4.2.2/lib/R/lib/libR.so
        linux-vdso.so.1 (0x00007fffbfcf4000)
        libblas.so.3 => /nix/store/f7bj3ac2bysmkgd7amnczz8gnpjavigz-blas-3/lib/libblas.so.3 (0x00007f82462f0000)
        libgfortran.so.5 => /nix/store/hnq2yysb10ds0hl9mnndq9clc9qrga83-gfortran-11.3.0-lib/lib/libgfortran.so.5 (0x00007f8246000000)
        libm.so.6 => /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libm.so.6 (0x00007f8245f20000)
```
I think the overlay misses the extra options required to activate BLAS. From [R Admin](https://cran.r-project.org/doc/manuals/r-release/R-admin.html#MKL):

```
MKL_LIB_PATH=/path/to/intel_mkl/mkl/lib/intel64
export LD_LIBRARY_PATH=$MKL_LIB_PATH
MKL="-L${MKL_LIB_PATH} -lmkl_gf_lp64 -lmkl_core -lmkl_gnu_thread -dl -fopenmp"
./configure --with-blas="$MKL" --with-lapack
```
MKL BLAS is a popular in R, so I thought an option made sense.
