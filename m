From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Adding MKL support
Date: Tue, 17 Jan 2023 04:54:34 +0000
Message-ID: <210977.c1384830362@nixpkgs.nixlore.dev>
In-Reply-To: <210977@nixpkgs.nixlore.dev>
References: <210977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210977#issuecomment-1384830362
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like R builds, but fails on the tests:
```
...
Matrix products: default
BLAS/LAPACK: /nix/store/bwvl225306vbcds1j2lmjb36fbygvf1i-blas-3/lib/libblas.so.3

locale:
[1] C

attached base packages:
[1] stats     graphics  grDevices utils     datasets  methods   base

loaded via a namespace (and not attached):
[1] compiler_4.2.1
check flags: -j4 SHELL=/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash VERBOSE=y check
make[1]: Entering directory '/build/R-4.2.1/tests'
make[2]: Entering directory '/build/R-4.2.1/tests'
make[3]: Entering directory '/build/R-4.2.1/tests/Examples'
Testing examples for package 'base'
Testing examples for package 'tools'
  comparing 'tools-Ex.Rout' to 'tools-Ex.Rout.save' ... OK
Testing examples for package 'utils'
Testing examples for package 'grDevices'
  comparing 'grDevices-Ex.Rout' to 'grDevices-Ex.Rout.save' ... OK
Testing examples for package 'graphics'
  comparing 'graphics-Ex.Rout' to 'graphics-Ex.Rout.save' ... OK
Testing examples for package 'stats'
Error: testing 'stats' failed
```
MKL's libblas.sp.3 does appear in the derivation of the blas that appears in the log:
```
{
  "/nix/store/gxscbxb61j649pwi4pb8r9kdmcb3jz9b-blas-3.drv": {
    "args": [
      "-e",
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"
    ],
    "builder": "/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash",
    "env": {
...
      "installPhase": "mkdir -p $out/lib $dev/include $dev/lib/pkgconfig\n\nlibblas=\"/nix/store/b7qsdza368vg0crll0r9fhb3dx2x7g7f-mkl-2021.1.1.52/lib/libblas.so.3\"\n\nif ! [ -e \"$libblas\" ]; then\n  echo \"$libblas does not exist, mkl-2021.1.1.52 does not provide libblas.\"\n  exit 1\nfi\n\n$NM -an \"$libblas\" | cut -f3 -d' ' > symbols\nfor symbol in caxpy ccopy cdotc cdotu cgbmv cgemm cgemv cgerc cgeru chbmv chemm chemv cher cher2 cher2k cherk chpmv chpr chpr2 crotg cscal csrot csscal cswap csymm csyr2k csyrk ctbmv ctbsv ctpmv ctpsv ctrmm ctrmv ctrsm ctrsv dasum daxpy dcabs1 dcopy ddot dgbmv dgemm dgemv dger dnrm2 drot drotg drotm drotmg dsbmv dscal dsdot dspmv dspr dspr2 dswap dsymm dsymv dsyr dsyr2 dsyr2k dsyrk dtbmv dtbsv dtpmv dtpsv dtrmm dtrmv dtrsm dtrsv dzasum dznrm2 icamax idamax isamax izamax lsame sasum saxpy scabs1 scasum scnrm2 scopy sdot sdsdot sgbmv sgemm sgemv sger snrm2 srot srotg srotm srotmg ssbmv sscal sspmv sspr sspr2 sswap ssymm ssymv ssyr ssyr2 ssyr2k ssyrk stbmv stbsv stpmv stpsv strmm strmv strsm strsv xerbla xerbla_array zaxpy zcopy zdotc zdotu zdrot zdscal zgbmv zgemm zgemv zgerc zgeru zhbmv zhemm zhemv zher zher2 zher2k zherk zhpmv zhpr zhpr2 zrotg zscal zswap zsymm zsyr2k zsyrk ztbmv ztbsv ztpmv ztpsv ztrmm ztrmv ztrsm ztrsv; do\n  grep -q \"^$symbol_$\" symbols || { echo \"$symbol\" was not found in \"$libblas\"; exit 1; }\ndone\n\ncp -L \"$libblas\" $out/lib/libblas.so.3\nchmod +w $out/lib/libblas.so.3\n\npatchelf --set-soname libblas.so.3 $out/lib/libblas.so.3\npatchelf --set-rpath \"$(patchelf --print-rpath $out/lib/libblas.so.3):/nix/store/b7qsdza368vg0crll0r9fhb3dx2x7g7f-mkl-2021.1.1.52/lib\" $out/lib/libblas.so.3\n\n  if [ \"$out/lib/libblas.so.3\" != \"$out/lib/libblas.so\" ]; then\n    ln -s $out/lib/libblas.so.3 \"$out/lib/libblas.so\"\n  fi\n\n  cat <<EOF > $dev/lib/pkgconfig/blas.pc\nName: blas\nVersion: 3\nDescription: BLAS FORTRAN implementation\nLibs: -L$out/lib -lblas\nCflags: -I$dev/include\nEOF\n\n  libcblas=\"/nix/store/b7qsdza368vg0crll0r9fhb3dx2x7g7f-mkl-2021.1.1.52/lib/libcblas.so.3\"\n\n  if ! [ -e \"$libcblas\" ]; then\n    echo \"$libcblas does not exist, mkl-2021.1.1.52 does not provide libcblas.\"\n    exit 1\n  fi\n\n  cp -L \"$libcblas\" $out/lib/libcblas.so.3\n  chmod +w $out/lib/libcblas.so.3\n\npatchelf --set-soname libcblas.so.3 $out/lib/libcblas.so.3\npatchelf --set-rpath \"$(patchelf --print-rpath $out/lib/libcblas.so.3):/nix/store/b7qsdza368vg0crll0r9fhb3dx2x7g7f-mkl-2021.1.1.52/lib\" $out/lib/libcblas.so.3\n  if [ \"$out/lib/libcblas.so.3\" != \"$out/lib/libcblas.so\" ]; then\n    ln -s $out/lib/libcblas.so.3 \"$out/lib/libcblas.so\"\n  fi\n\n  cp /nix/store/g9zbdx8kw97j4rgacc1jqxk05nfmddn4-liblapack-3.10.1/include/cblas{,_mangling}.h $dev/include\n\n  cat <<EOF > $dev/lib/pkgconfig/cblas.pc\nName: cblas\nVersion: 3\nDescription: BLAS C implementation\nCflags: -I$dev/include\nLibs: -L$out/lib -lcblas\nEOF\nmkdir -p $out/nix-support\necho 'export MKL_INTERFACE_LAYER=LP64,GNU' > $out/nix-support/setup-hook\nln -s $out/lib/libblas.so.3 $out/lib/libmkl_rt.so\nln -sf /nix/store/b7qsdza368vg0crll0r9fhb3dx2x7g7f-mkl-2021.1.1.52/include/* $dev/include\n",
...
```
Am I doing something silly?
```
➜ cat default.nix
with import <nixpkgs> {
  overlays = [
    (_: super:
      with super; {
        blas = blas.override {blasProvider = mkl;};
        lapack = lapack.override {lapackProvider = mkl;};
      })
  ];
}; R
```
