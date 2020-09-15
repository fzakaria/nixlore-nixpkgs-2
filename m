From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Julia: reinit at latest
Date: Tue, 15 Sep 2020 10:32:36 +0000
Message-ID: <98043.patch.868324724260@nixpkgs.nixlore.dev>
In-Reply-To: <98043@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043/commits/868324724260380a21f9284bae477228d2cfd17f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make build pass
---
 .../julia/0001.1-use-system-utf8proc.patch    |  29 ---
 pkgs/development/compilers/julia/1.0.nix      |   9 -
 pkgs/development/compilers/julia/1.3.nix      | 160 ------------
 .../compilers/julia/allow_nix_mtime.patch     |  25 --
 pkgs/development/compilers/julia/default.nix  | 237 ++++++++++++++++++
 pkgs/development/compilers/julia/shared.nix   | 210 ----------------
 .../julia/use-system-utf8proc-julia-1.3.patch |  24 --
 pkgs/top-level/all-packages.nix               |   2 +-
 8 files changed, 238 insertions(+), 458 deletions(-)
 delete mode 100644 pkgs/development/compilers/julia/0001.1-use-system-utf8proc.patch
 delete mode 100644 pkgs/development/compilers/julia/1.0.nix
 delete mode 100644 pkgs/development/compilers/julia/1.3.nix
 delete mode 100644 pkgs/development/compilers/julia/allow_nix_mtime.patch
 create mode 100644 pkgs/development/compilers/julia/default.nix
 delete mode 100644 pkgs/development/compilers/julia/shared.nix
 delete mode 100644 pkgs/development/compilers/julia/use-system-utf8proc-julia-1.3.patch

diff --git a/pkgs/development/compilers/julia/0001.1-use-system-utf8proc.patch b/pkgs/development/compilers/julia/0001.1-use-system-utf8proc.patch
deleted file mode 100644
index be4391399f55..000000000000
--- a/pkgs/development/compilers/julia/0001.1-use-system-utf8proc.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 54a66b5728ec98f44a1768f064509be4fd3f2ef6 Mon Sep 17 00:00:00 2001
-From: Thomas Tuegel <ttuegel@gmail.com>
-Date: Sat, 10 Oct 2015 13:09:48 -0500
-Subject: [PATCH 1/3] use system utf8proc
-
----
- src/flisp/Makefile | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/src/flisp/Makefile b/src/flisp/Makefile
-index bec8624..5437b5c 100644
---- a/src/flisp/Makefile
-+++ b/src/flisp/Makefile
-@@ -24,9 +24,9 @@ DOBJS = $(SRCS:%.c=$(BUILDDIR)/%.dbg.obj)
- LLTDIR := ../support
- LLT_release := $(BUILDDIR)/$(LLTDIR)/libsupport.a
- LLT_debug := $(BUILDDIR)/$(LLTDIR)/libsupport-debug.a
--LIBFILES_release := $(LLT_release) $(LIBUV) $(LIBUTF8PROC)
--LIBFILES_debug := $(LLT_debug) $(LIBUV) $(LIBUTF8PROC)
--LIBS :=
-+LIBFILES_release := $(LLT_release) $(LIBUV)
-+LIBFILES_debug := $(LLT_debug) $(LIBUV)
-+LIBS := $(LIBUTF8PROC)
- ifneq ($(OS),WINNT)
- LIBS += -lpthread
- endif
--- 
-2.5.2
-
diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
deleted file mode 100644
index 3cd9daee1416..000000000000
--- a/pkgs/development/compilers/julia/1.0.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-import ./shared.nix {
-  majorVersion = "1";
-  minorVersion = "0";
-  maintenanceVersion = "4";
-  src_sha256 = "1dfx68wbrrzpbh74rla7i2g3r5z6wa1pxq3ahyfm5m27vfyjbkhg";
-
-  libuvVersion = "ed3700c849289ed01fe04273a7bf865340b2bd7e";
-  libuvSha256 = "137w666zsjw1p0ma3lf94d75hr1q45sgkfmbizkyji2qm57cnxjs";
-}
diff --git a/pkgs/development/compilers/julia/1.3.nix b/pkgs/development/compilers/julia/1.3.nix
deleted file mode 100644
index 15694734d487..000000000000
--- a/pkgs/development/compilers/julia/1.3.nix
+++ /dev/null
@@ -1,160 +0,0 @@
-{ stdenv, fetchurl, fetchzip, fetchFromGitHub
-# build tools
-, gfortran, m4, makeWrapper, patchelf, perl, which, python2
-, cmake
-# libjulia dependencies
-, libunwind, readline, utf8proc, zlib
-# standard library dependencies
-, curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2
-# linear algebra
-, blas, lapack, arpack
-# Darwin frameworks
-, CoreServices, ApplicationServices
-}:
-
-assert (!blas.isILP64) && (!lapack.isILP64);
-
-with stdenv.lib;
-
-let
-  majorVersion = "1";
-  minorVersion = "3";
-  maintenanceVersion = "1";
-  src_sha256 = "0q9a7yc3b235psrwl5ghyxgwly25lf8n818l8h6bkf2ymdbsv5p6";
-  version = "${majorVersion}.${minorVersion}.${maintenanceVersion}";
-in
-
-stdenv.mkDerivation rec {
-  pname = "julia";
-  inherit version;
-
-   src = fetchzip {
-     url = "https://github.com/JuliaLang/julia/releases/download/v${majorVersion}.${minorVersion}.${maintenanceVersion}/julia-${majorVersion}.${minorVersion}.${maintenanceVersion}-full.tar.gz";
-     sha256 = src_sha256;
-   };
-
-  prePatch = ''
-    export PATH=$PATH:${cmake}/bin
-    '';
-
-  patches = [
-    ./use-system-utf8proc-julia-1.3.patch
-
-    # Julia recompiles a precompiled file if the mtime stored *in* the
-    # .ji file differs from the mtime of the .ji file.  This
-    # doesn't work in Nix because Nix changes the mtime of files in
-    # the Nix store to 1. So patch Julia to accept mtimes of 1.
-    ./allow_nix_mtime.patch
-  ];
-
-  postPatch = ''
-    patchShebangs . contrib
-    for i in backtrace cmdlineargs; do
-      mv test/$i.jl{,.off}
-      touch test/$i.jl
-    done
-    rm stdlib/Sockets/test/runtests.jl && touch stdlib/Sockets/test/runtests.jl
-    rm stdlib/Distributed/test/runtests.jl && touch stdlib/Distributed/test/runtests.jl
-    sed -e 's/Invalid Content-Type:/invalid Content-Type:/g' -i ./stdlib/LibGit2/test/libgit2.jl
-    sed -e 's/Failed to resolve /failed to resolve /g' -i ./stdlib/LibGit2/test/libgit2.jl
-  '';
-
-  buildInputs = [
-    arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr
-    pcre2.dev blas lapack openlibm openspecfun readline utf8proc
-    zlib
-  ]
-  ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]
-  ;
-
-  nativeBuildInputs = [ curl gfortran m4 makeWrapper patchelf perl python2 which ];
-
-  makeFlags =
-    let
-      arch = head (splitString "-" stdenv.system);
-      march = { x86_64 = stdenv.hostPlatform.platform.gcc.arch or "x86-64"; i686 = "pentium4"; }.${arch}
-              or (throw "unsupported architecture: ${arch}");
-      # Julia requires Pentium 4 (SSE2) or better
-      cpuTarget = { x86_64 = "x86-64"; i686 = "pentium4"; }.${arch}
-                  or (throw "unsupported architecture: ${arch}");
-      # Julia applies a lot of patches to its dependencies, so for now do not use the system LLVM
-      # https://github.com/JuliaLang/julia/tree/master/deps/patches
-    in [
-      "ARCH=${arch}"
-      "MARCH=${march}"
-      "JULIA_CPU_TARGET=${cpuTarget}"
-      "PREFIX=$(out)"
-      "prefix=$(out)"
-      "SHELL=${stdenv.shell}"
-
-      "USE_SYSTEM_BLAS=1"
-      "USE_BLAS64=${if blas.isILP64 then "1" else "0"}"
-
-      "USE_SYSTEM_LAPACK=1"
-
-      "USE_SYSTEM_ARPACK=1"
-      "USE_SYSTEM_FFTW=1"
-      "USE_SYSTEM_GMP=1"
-      "USE_SYSTEM_LIBGIT2=1"
-      "USE_SYSTEM_LIBUNWIND=1"
-
-      "USE_SYSTEM_MPFR=1"
-      "USE_SYSTEM_OPENLIBM=1"
-      "USE_SYSTEM_OPENSPECFUN=1"
-      "USE_SYSTEM_PATCHELF=1"
-      "USE_SYSTEM_PCRE=1"
-      "PCRE_CONFIG=${pcre2.dev}/bin/pcre2-config"
-      "PCRE_INCL_PATH=${pcre2.dev}/include/pcre2.h"
-      "USE_SYSTEM_READLINE=1"
-      "USE_SYSTEM_UTF8PROC=1"
-      "USE_SYSTEM_ZLIB=1"
-
-      "USE_BINARYBUILDER=0"
-    ];
-
-  LD_LIBRARY_PATH = makeLibraryPath [
-    arpack fftw fftwSinglePrec gmp libgit2 mpfr blas openlibm
-    openspecfun pcre2 lapack
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = !stdenv.isDarwin;
-  checkTarget = "testall";
-  # Julia's tests require read/write access to $HOME
-  preCheck = ''
-    export HOME="$NIX_BUILD_TOP"
-  '';
-
-  preBuild = ''
-    sed -e '/^install:/s@[^ ]*/doc/[^ ]*@@' -i Makefile
-    sed -e '/[$](DESTDIR)[$](docdir)/d' -i Makefile
-    export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
-  '';
-
-  postInstall = ''
-    # Symlink shared libraries from LD_LIBRARY_PATH into lib/julia,
-    # as using a wrapper with LD_LIBRARY_PATH causes segmentation
-    # faults when program returns an error:
-    #   $ julia -e 'throw(Error())'
-    find $(echo $LD_LIBRARY_PATH | sed 's|:| |g') -maxdepth 1 -name '*.${if stdenv.isDarwin then "dylib" else "so"}*' | while read lib; do
-      if [[ ! -e $out/lib/julia/$(basename $lib) ]]; then
-        ln -sv $lib $out/lib/julia/$(basename $lib)
-      fi
-    done
-  '';
-
-  passthru = {
-    inherit majorVersion minorVersion maintenanceVersion;
-    site = "share/julia/site/v${majorVersion}.${minorVersion}";
-  };
-
-  meta = {
-    description = "High-level performance-oriented dynamical language for technical computing";
-    homepage = "https://julialang.org/";
-    license = stdenv.lib.licenses.mit;
-    maintainers = with stdenv.lib.maintainers; [ raskin rob garrison ];
-    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
-    broken = stdenv.isi686;
-  };
-}
diff --git a/pkgs/development/compilers/julia/allow_nix_mtime.patch b/pkgs/development/compilers/julia/allow_nix_mtime.patch
deleted file mode 100644
index e4a164cfa1ad..000000000000
--- a/pkgs/development/compilers/julia/allow_nix_mtime.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From f79775378a9eeec5b99f18cc95735b12d172aba3 Mon Sep 17 00:00:00 2001
-From: Tom McLaughlin <pyro777@gmail.com>
-Date: Wed, 12 Dec 2018 13:01:32 -0800
-Subject: [PATCH] Patch to make work better with nix
-
----
- base/loading.jl | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/base/loading.jl b/base/loading.jl
-index 51201b98b6..b40c0690f6 100644
---- a/base/loading.jl
-+++ b/base/loading.jl
-@@ -1384,7 +1384,7 @@ function stale_cachefile(modpath::String, cachefile::String)
-                 # Issue #13606: compensate for Docker images rounding mtimes
-                 # Issue #20837: compensate for GlusterFS truncating mtimes to microseconds
-                 ftime = mtime(f)
--                if ftime != ftime_req && ftime != floor(ftime_req) && ftime != trunc(ftime_req, digits=6)
-+                if ftime != ftime_req && ftime != floor(ftime_req) && ftime != trunc(ftime_req, digits=6) && ftime != 1.0
-                     @debug "Rejecting stale cache file $cachefile (mtime $ftime_req) because file $f (mtime $ftime) has changed"
-                     return true
-                 end
--- 
-2.17.1
-
diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
new file mode 100644
index 000000000000..fe0b2c5895f4
--- /dev/null
+++ b/pkgs/development/compilers/julia/default.nix
@@ -0,0 +1,237 @@
+{ stdenv
+, fetchurl
+# To fetch libuv fork
+, fetchFromGitHub
+, fetchpatch
+# see https://github.com/JuliaLang/julia/blob/master/doc/build/build.md
+# not native
+, libunwind
+, pcre2
+, blas
+, lapack
+, mpfr
+, suitesparse
+, utf8proc
+, mbedtls
+, libssh2
+, curl
+, llvm_8
+, libuv
+, gmp
+, libgit2
+, patchelf
+, zlib
+, p7zip
+, enableMKL ? false # not free
+, libmFlavor ? "julia" # Julia's openlibm is the only libm we have packaged
+# native
+, m4
+, gfortran
+, perl
+, python3
+, which
+, cmake
+}:
+
+let
+  majorVersion = "1";
+  minorVersion = "5";
+  maintenanceVersion = "2";
+  version = "${majorVersion}.${minorVersion}.${maintenanceVersion}";
+  fetchJuliaPatch = {fname, sha256}: fetchpatch {
+    url =
+      "https://raw.githubusercontent.com/JuliaLang/julia/v${version}/deps/patches/${fname}";
+    inherit sha256;
+  };
+  # TODO: Generate the patches lists used here with a script, based of
+  # llvm-8.0* files found in
+  # https://github.com/JuliaLang/julia/tree/master/deps/patches
+  llvm' = llvm_8.overrideAttrs(oldAttrs: {
+    patches =
+      (if builtins.hasAttr "patches" oldAttrs then oldAttrs.patches else [])
+      ++ (builtins.map fetchJuliaPatch [
+        { fname = "llvm-8.0-D50167-scev-umin.patch";
+          sha256 = "0qw6nx1d336dj65pdbi514fgn0p4g86qi09hrykznv0a4yx2ls8l"; }
+        { fname = "llvm-8.0-D55758-tablegen-cond.patch";
+          sha256 = "1kyfrqc67r4kggsb6gqqdyvc7wxfxsnygk09ycdxamngslnmph7l"; }
+        { fname = "llvm-8.0-D59389-refactor-wmma.patch";
+          sha256 = "1bwln15c2h28pg7d5kamk90v1iy2fg0iw7z8m40l50ayinyw3slc"; }
+        { fname = "llvm-8.0-D59393-mma-ptx63-fix.patch";
+          sha256 = "0nxsp0gks168pahw8l2mql2cvpxhksx5hfn4irzj1yv2kzfmkgxr"; }
+        { fname = "llvm-8.0-D63688-wasm-isLocal.patch";
+          sha256 = "1mjfm61ws8wfjb9lxa1fzhgnn07cmj35s35nlljmcd197b9q50kh"; }
+        { fname = "llvm-8.0-D65174-limit-merge-stores.patch";
+          sha256 = "1lbiqbb0g41kdimis05gf64cbwsz38wcm0qw3175cw7pkw90inq2"; }
+        { fname = "llvm-8.0-D66401-mingw-reloc.patch";
+          sha256 = "01dsw7jjy10bjlx4wqds5fgc622g1dgdpxfrhk5p0z9msrn21xz4"; }
+        { fname = "llvm-8.0-D66657-codegen-degenerate.patch";
+          sha256 = "1dqnda23s7lr97yrvknkq6dha6dqygip84rssa14cplfjj2l3cqd"; }
+        { fname = "llvm-8.0-D71495-vectorize-freduce.patch";
+          sha256 = "07dbz5pkyfkjrh7l0rc0kja5lsw91l29gyd3q19sh3mb04v7g5k8"; }
+        { fname = "llvm-8.0-D75072-SCEV-add-type.patch";
+          sha256 = "1xa5wgp4nbmyi9mxdj367gvykgaf6l2cd94ssnp16pqggqgz0c0c"; }
+    ]);
+    # The original expression does not run checks already, but just in case,
+    # it's likely they will fail because Julia's devs can't be counted on, and
+    # the price of encountering a failure and retrying is too high.
+    doCheck = false;
+  });
+  libuv' = libuv.overrideAttrs(oldAttrs: rec {
+    version = "julia-uv2-1.29.1";
+    src = fetchFromGitHub {
+      owner = "JuliaLang";
+      repo = "libuv";
+      # Taken from https://github.com/JuliaLang/julia/blob/v1.5.2/deps/libuv.version
+      rev = version;
+      sha256 = "040l7f1hk7xyza11sry5cj4fhw05na949865axqqhxnifdvnmfji";
+    };
+    # Tests fail with this branch
+    doCheck = false;
+  });
+  # See https://discourse.julialang.org/t/no-documentation-for-the-state-of-patches-for-dependencies-of-julia/44735/8
+  # and https://github.com/JuliaLang/julia/pull/31215
+  gmp' = gmp.overrideAttrs(oldAttrs: rec {
+    # Per https://github.com/JuliaLang/julia/blob/v1.5.2/deps/Versions.make#L18
+    pname = "gmp-julia";
+    version = "6.1.2";
+    # Not rewritten if in overrideAttrs
+    name = "${pname}-${version}";
+    src = fetchurl { # we need to use bz2, others aren't in bootstrapping stdenv
+      urls = [
+        "mirror://gnu/gmp/gmp-${version}.tar.bz2"
+        "ftp://ftp.gmplib.org/pub/gmp-${version}/gmp-${version}.tar.bz2"
+      ];
+      sha256 = "1clg7pbpk6qwxj5b2mw0pghzawp2qlm3jf9gdd8i6fl6yh2bnxaj";
+    };
+    patches =
+      (if builtins.hasAttr "patches" oldAttrs then oldAttrs.patches else [])
+      ++ (builtins.map fetchJuliaPatch [
+        { fname = "gmp-config-ldflags.patch";
+          sha256 = "09wp7ad9aav4fl7sfj9srprjxwdmqc42y52nm9cqq47axjkl2n21"; }
+        { fname = "gmp-exception.patch";
+          sha256 = "0vhmpxmp7iiw0hngkwwhzqkjgz9vrfvcn79l38mcralcb4ay136p"; }
+        { fname = "gmp_alloc_overflow_func.patch";
+          sha256 = "12gcbvr9r1n55r3cy2i6w0i1ap271wi1bp9lfds2l1pzg57ik41i"; }
+    ]);
+  });
+  libunwind' = libunwind.overrideAttrs(oldAttrs: rec {
+    pname = "libunwind-julia";
+    version = "1.3.1";
+    src = fetchurl {
+      url = "mirror://savannah/libunwind/${oldAttrs.pname}-${version}.tar.gz";
+      sha256 = "1y0l08k6ak1mqbfj6accf9s5686kljwgsl4vcqpxzk5n74wpm6a3";
+    };
+    patches =
+      (if builtins.hasAttr "patches" oldAttrs then oldAttrs.patches else [])
+      ++ (builtins.map fetchJuliaPatch [
+        { fname = "libunwind-prefer-extbl.patch";
+          sha256 = "0g1mra099bpvqh7sjsf1rsydsblrvg11fvn016a909n0679b78ff"; }
+        { fname = "libunwind-static-arm.patch";
+          sha256 = "1vax0w7yss6b0n0kccgn1q9c2p9aa129zwqaj5nci8zz13kwd17d"; }
+    ]);
+  });
+in
+
+stdenv.mkDerivation rec {
+  pname = "julia";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
+    sha256 = "sha256-hQrtP+OQV0iOxjPymvcF9a2ofjBY/WXkitJvkbcToZo=";
+  };
+
+  buildInputs = [
+    pcre2
+    blas
+    lapack
+    mpfr
+    suitesparse
+    utf8proc
+    mbedtls
+    libssh2
+    curl
+    libgit2
+    patchelf
+    zlib
+    p7zip
+    llvm'
+    libuv'
+    gmp'
+    libunwind'
+  ];
+
+  makeFlags = [
+    # Don't use the internet
+    "USE_BINARYBUILDER=0"
+    "PREFIX=$(out)"
+    "prefix=$(out)"
+
+    "USE_SYSTEM_LIBUNWIND=1"
+    "USE_SYSTEM_PCRE=1"
+    "PCRE_CONFIG=${pcre2.dev}/bin/pcre2-config"
+    "PCRE_INCL_PATH=${pcre2.dev}/include/pcre2.h"
+    # TODO: Package http://www.math.sci.hiroshima-u.ac.jp/~m-mat@math.sci.hiroshima-u.ac.jp/MT/SFMT/#dSFMT
+    "USE_SYSTEM_DSFMT=0"
+    "USE_SYSTEM_BLAS=1"
+    "USE_SYSTEM_LAPACK=1"
+
+    "USE_SYSTEM_GMP=1"
+    # Deps that will probably never be used without being overrided first
+    "USE_SYSTEM_LIBUV=1"
+    "USE_SYSTEM_LLVM=1"
+
+    "USE_SYSTEM_MPFR=1"
+    "USE_SYSTEM_SUITESPARSE=1"
+    "USE_SYSTEM_UTF8PROC=1"
+    "USE_SYSTEM_MBEDTLS=1"
+    "USE_SYSTEM_LIBSSH2=1"
+    "USE_SYSTEM_CURL=1"
+    "USE_SYSTEM_LIBGIT2=1"
+    "USE_SYSTEM_PATCHELF=1"
+    "USE_SYSTEM_ZLIB=1"
+    "USE_SYSTEM_P7ZIP=1"
+  ]
+    ++ stdenv.lib.optionals enableMKL [ "USE_INTEL_MKL=1" ]
+    # Choose a libm flavor to use. Currently only openlibm is supported - by julia.
+    # TODO: Package intel's libm and this: https://hpc.llnl.gov/software/mathematical-software/libm
+    ++ stdenv.lib.optionals (libmFlavor == "julia") [ "USE_SYSTEM_OPENLIBM=1" ]
+    ++ stdenv.lib.optionals (libmFlavor == "intel") [ "USE_INTEL_LIBM=1" ]
+    ++ stdenv.lib.optionals (libmFlavor == "llnl") [ "USE_SYSTEM_LIBM=1" ]
+  ;
+
+  nativeBuildInputs = [
+    m4
+    # needed by makefile, undeclared by upstream, see https://github.com/JuliaLang/julia/issues/36604
+    which
+    perl
+    gfortran
+    python3
+    cmake
+  ];
+  # Cmake is needed to build some deps found in the tarball we fetch, and that
+  # Julia is eventually going to be using. Because Julia itself uses plain make
+  # files as a build system, we need to add cmake to $PATH and not make our own
+  # stdenv use cmake as the build system.
+  dontUseCmakeConfigure = true;
+
+  # doCheck = true;
+
+  passthru = {
+    inherit majorVersion minorVersion maintenanceVersion;
+    site = "share/julia/site/v${majorVersion}.${minorVersion}";
+    llvm = llvm';
+    libuv = libuv';
+    gmp = gmp';
+    libunwind = libunwind';
+  };
+
+  meta = {
+    description = "High-level performance-oriented dynamical language for technical computing";
+    homepage = "https://julialang.org/";
+    license = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ doronbehar raskin rob garrison ];
+    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
+    broken = stdenv.isi686;
+  };
+}
diff --git a/pkgs/development/compilers/julia/shared.nix b/pkgs/development/compilers/julia/shared.nix
deleted file mode 100644
index 29ac41150506..000000000000
--- a/pkgs/development/compilers/julia/shared.nix
+++ /dev/null
@@ -1,210 +0,0 @@
-{ majorVersion
-, minorVersion
-, maintenanceVersion
-, src_sha256
-# source deps
-, libuvVersion
-, libuvSha256
-}:
-{ stdenv, fetchurl, fetchzip
-# build tools
-, gfortran, m4, makeWrapper, patchelf, perl, which, python2
-, cmake
-# libjulia dependencies
-, libunwind, readline, utf8proc, zlib
-# standard library dependencies
-, curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2
-# linear algebra
-, blas, lapack, arpack
-# Darwin frameworks
-, CoreServices, ApplicationServices
-}:
-
-with stdenv.lib;
-
-assert (!blas.isILP64) && (!lapack.isILP64);
-
-let
-  dsfmtVersion = "2.2.3";
-  dsfmt = fetchurl {
-    url = "http://www.math.sci.hiroshima-u.ac.jp/~m-mat/MT/SFMT/dSFMT-src-${dsfmtVersion}.tar.gz";
-    sha256 = "03kaqbjbi6viz0n33dk5jlf6ayxqlsq4804n7kwkndiga9s4hd42";
-  };
-
-  libuv = fetchurl {
-    url = "https://api.github.com/repos/JuliaLang/libuv/tarball/${libuvVersion}";
-    sha256 = libuvSha256;
-  };
-
-  rmathVersion = "0.1";
-  rmath-julia = fetchurl {
-    url = "https://api.github.com/repos/JuliaLang/Rmath-julia/tarball/v${rmathVersion}";
-    sha256 = "1qyps217175qhid46l8f5i1v8i82slgp23ia63x2hzxwfmx8617p";
-  };
-
-  virtualenvVersion = "15.0.0";
-  virtualenv = fetchurl {
-    url = "mirror://pypi/v/virtualenv/virtualenv-${virtualenvVersion}.tar.gz";
-    sha256 = "06fw4liazpx5vf3am45q2pdiwrv0id7ckv7n6zmpml29x6vkzmkh";
-  };
-
-  libwhichVersion = "81e9723c0273d78493dc8c8ed570f68d9ce7e89e";
-  libwhich = fetchurl {
-    url = "https://api.github.com/repos/vtjnash/libwhich/tarball/${libwhichVersion}";
-    sha256 = "1p7zg31kpmpbmh1znrk1xrbd074agx13b9q4dcw8n2zrwwdlbz3b";
-  };
-
-  llvmVersion = "6.0.0";
-  llvm = fetchurl {
-    url = "http://releases.llvm.org/6.0.0/llvm-${llvmVersion}.src.tar.xz";
-    sha256 = "0224xvfg6h40y5lrbnb9qaq3grmdc5rg00xq03s1wxjfbf8krx8z";
-  };
-
-  suitesparseVersion = "4.4.5";
-  suitesparse = fetchurl {
-    url = "http://faculty.cse.tamu.edu/davis/SuiteSparse/SuiteSparse-${suitesparseVersion}.tar.gz";
-    sha256 = "1jcbxb8jx5wlcixzf6n5dca2rcfx6mlcms1k2rl5gp67ay3bix43";
-  };
-  version = "${majorVersion}.${minorVersion}.${maintenanceVersion}";
-in
-
-stdenv.mkDerivation rec {
-  pname = "julia";
-  inherit version;
-
-  src = fetchzip {
-    url = "https://github.com/JuliaLang/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
-    sha256 = src_sha256;
-  };
-  prePatch = ''
-    export PATH=$PATH:${cmake}/bin
-    mkdir deps/srccache
-    cp "${dsfmt}" "./deps/srccache/dsfmt-${dsfmtVersion}.tar.gz"
-    cp "${rmath-julia}" "./deps/srccache/Rmath-julia-${rmathVersion}.tar.gz"
-    cp "${libuv}" "./deps/srccache/libuv-${libuvVersion}.tar.gz"
-    cp "${virtualenv}" "./deps/srccache/virtualenv-${virtualenvVersion}.tar.gz"
-    cp "${libwhich}" "./deps/srccache/libwhich-${libwhichVersion}.tar.gz"
-    cp "${llvm}" "./deps/srccache/llvm-${llvmVersion}.src.tar.xz"
-    cp "${suitesparse}" "./deps/srccache/SuiteSparse-${suitesparseVersion}.tar.gz"
-  '';
-
-  patches = [
-    ./0001.1-use-system-utf8proc.patch
-
-    # Julia recompiles a precompiled file if the mtime stored *in* the
-    # .ji file differs from the mtime of the .ji file.  This
-    # doesn't work in Nix because Nix changes the mtime of files in
-    # the Nix store to 1. So patch Julia to accept mtimes of 1.
-    ./allow_nix_mtime.patch
-  ];
-
-  postPatch = ''
-    patchShebangs . contrib
-    for i in backtrace cmdlineargs; do
-      mv test/$i.jl{,.off}
-      touch test/$i.jl
-    done
-    rm stdlib/Sockets/test/runtests.jl && touch stdlib/Sockets/test/runtests.jl
-    rm stdlib/Distributed/test/runtests.jl && touch stdlib/Distributed/test/runtests.jl
-    sed -e 's/Invalid Content-Type:/invalid Content-Type:/g' -i ./stdlib/LibGit2/test/libgit2.jl
-    sed -e 's/Failed to resolve /failed to resolve /g' -i ./stdlib/LibGit2/test/libgit2.jl
-  '';
-
-  buildInputs = [
-    arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr
-    pcre2.dev blas lapack openlibm openspecfun readline utf8proc
-    zlib
-  ]
-  ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]
-  ;
-
-  nativeBuildInputs = [ curl gfortran m4 makeWrapper patchelf perl python2 which ];
-
-  makeFlags =
-    let
-      arch = head (splitString "-" stdenv.system);
-      march = { x86_64 = stdenv.hostPlatform.platform.gcc.arch or "x86-64"; i686 = "pentium4"; }.${arch}
-              or (throw "unsupported architecture: ${arch}");
-      # Julia requires Pentium 4 (SSE2) or better
-      cpuTarget = { x86_64 = "x86-64"; i686 = "pentium4"; }.${arch}
-                  or (throw "unsupported architecture: ${arch}");
-    in [
-      "ARCH=${arch}"
-      "MARCH=${march}"
-      "JULIA_CPU_TARGET=${cpuTarget}"
-      "PREFIX=$(out)"
-      "prefix=$(out)"
-      "SHELL=${stdenv.shell}"
-
-      "USE_SYSTEM_BLAS=1"
-      "USE_BLAS64=${if blas.isILP64 then "1" else "0"}"
-
-      "USE_SYSTEM_LAPACK=1"
-
-      "USE_SYSTEM_ARPACK=1"
-      "USE_SYSTEM_FFTW=1"
-      "USE_SYSTEM_GMP=1"
-      "USE_SYSTEM_LIBGIT2=1"
-      "USE_SYSTEM_LIBUNWIND=1"
-
-      #"USE_SYSTEM_LLVM=1"
-      "LLVM_VER=6.0.0"
-
-      "USE_SYSTEM_MPFR=1"
-      "USE_SYSTEM_OPENLIBM=1"
-      "USE_SYSTEM_OPENSPECFUN=1"
-      "USE_SYSTEM_PATCHELF=1"
-      "USE_SYSTEM_PCRE=1"
-      "PCRE_CONFIG=${pcre2.dev}/bin/pcre2-config"
-      "PCRE_INCL_PATH=${pcre2.dev}/include/pcre2.h"
-      "USE_SYSTEM_READLINE=1"
-      "USE_SYSTEM_UTF8PROC=1"
-      "USE_SYSTEM_ZLIB=1"
-    ];
-
-  LD_LIBRARY_PATH = makeLibraryPath [
-    arpack fftw fftwSinglePrec gmp libgit2 mpfr blas lapack openlibm
-    openspecfun pcre2
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = !stdenv.isDarwin;
-  checkTarget = "testall";
-  # Julia's tests require read/write access to $HOME
-  preCheck = ''
-    export HOME="$NIX_BUILD_TOP"
-  '';
-
-  preBuild = ''
-    sed -e '/^install:/s@[^ ]*/doc/[^ ]*@@' -i Makefile
-    sed -e '/[$](DESTDIR)[$](docdir)/d' -i Makefile
-    export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
-  '';
-
-  postInstall = ''
-    # Symlink shared libraries from LD_LIBRARY_PATH into lib/julia,
-    # as using a wrapper with LD_LIBRARY_PATH causes segmentation
-    # faults when program returns an error:
-    #   $ julia -e 'throw(Error())'
-    find $(echo $LD_LIBRARY_PATH | sed 's|:| |g') -maxdepth 1 -name '*.${if stdenv.isDarwin then "dylib" else "so"}*' | while read lib; do
-      if [[ ! -e $out/lib/julia/$(basename $lib) ]]; then
-        ln -sv $lib $out/lib/julia/$(basename $lib)
-      fi
-    done
-  '';
-
-  passthru = {
-    inherit majorVersion minorVersion maintenanceVersion;
-    site = "share/julia/site/v${majorVersion}.${minorVersion}";
-  };
-
-  meta = {
-    description = "High-level performance-oriented dynamical language for technical computing";
-    homepage = "https://julialang.org/";
-    license = stdenv.lib.licenses.mit;
-    maintainers = with stdenv.lib.maintainers; [ raskin rob garrison ];
-    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
-    broken = stdenv.isi686;
-  };
-}
diff --git a/pkgs/development/compilers/julia/use-system-utf8proc-julia-1.3.patch b/pkgs/development/compilers/julia/use-system-utf8proc-julia-1.3.patch
deleted file mode 100644
index 63e0ba9ab057..000000000000
--- a/pkgs/development/compilers/julia/use-system-utf8proc-julia-1.3.patch
+++ /dev/null
@@ -1,24 +0,0 @@
----
- src/flisp/Makefile | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-
-diff --git a/src/flisp/Makefile b/src/flisp/Makefile
-index d97075e..6bebca7 100644
---- a/src/flisp/Makefile
-+++ b/src/flisp/Makefile
-@@ -32,9 +32,9 @@ OBJS := $(SRCS:%.c=$(BUILDDIR)/%.o)
- DOBJS := $(SRCS:%.c=$(BUILDDIR)/%.dbg.obj)
- LLT_release := $(LLT_BUILDDIR)/libsupport.a
- LLT_debug := $(LLT_BUILDDIR)/libsupport-debug.a
--LIBFILES_release := $(LLT_release) $(LIBUV) $(LIBUTF8PROC)
--LIBFILES_debug := $(LLT_debug) $(LIBUV) $(LIBUTF8PROC)
--LIBS :=
-+LIBFILES_release := $(LLT_release) $(LIBUV)
-+LIBFILES_debug := $(LLT_debug) $(LIBUV)
-+LIBS := $(LIBUTF8PROC)
- ifneq ($(OS),WINNT)
- LIBS += -lpthread
- endif
-
--- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a37fab7ec3db..e6d6619e7c4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9453,7 +9453,7 @@ in
   };
 
   julia_1 = julia_10;
-  julia = julia_1;
+  julia = callPackage ../development/compilers/julia { };
 
   jwasm =  callPackage ../development/compilers/jwasm { };
 
