From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Wed, 28 Oct 2020 00:41:18 +0000
Message-ID: <98043.c717624363@nixpkgs.nixlore.dev>
In-Reply-To: <98043@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-717624363
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this today rebased on top of 5d0e2dedd5594cdf3ebbda8bc61310e227235a9c, and got the following build error:
```
01:38:51|~/config|master⚡*
λ nix-env -f /home/matklad/projects/nixpkgs -iA julia
installing 'julia-1.5.2'
these derivations will be built:
  /nix/store/w8z1i4130m7jhqnllzgpfbpbspq91k87-julia-1.5.2.drv
building '/nix/store/w8z1i4130m7jhqnllzgpfbpbspq91k87-julia-1.5.2.drv'...
unpacking sources
unpacking source archive /nix/store/01m42pwxzzd188jbbixvjz2ywpf6hsbq-julia-1.5.2-full.tar.gz
source root is julia-1.5.2
setting SOURCE_DATE_EPOCH to timestamp 1600924982 of file julia-1.5.2/deps/srccache/objconv.zip
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash USE_BINARYBUILDER=0 PREFIX=\$\(out\) prefix=\$\(out\) USE_SYSTEM_LIBUNWIND=1 USE_SYSTEM_PCRE=1 PCRE_CONFIG=/nix/store/vcxly22i1csi2xbjyjvsn6vk19cf5lnw-pcre2-10.35-dev/bin/pcre2-config PCRE_INCL_PATH=/nix/store/vcxly22i1csi2xbjyjvsn6vk19cf5lnw-pcre2-10.35-dev/include/pcre2.h USE_SYSTEM_DSFMT=0 USE_SYSTEM_BLAS=1 USE_SYSTEM_LAPACK=1 USE_SYSTEM_GMP=1 USE_SYSTEM_LIBUV=1 USE_SYSTEM_LLVM=1 USE_SYSTEM_MPFR=1 USE_SYSTEM_SUITESPARSE=1 USE_SYSTEM_UTF8PROC=1 USE_SYSTEM_MBEDTLS=1 USE_SYSTEM_LIBSSH2=1 USE_SYSTEM_CURL=1 USE_SYSTEM_LIBGIT2=1 USE_SYSTEM_PATCHELF=1 USE_SYSTEM_ZLIB=1 USE_SYSTEM_P7ZIP=1 USE_SYSTEM_OPENLIBM=1
Warning: git information unavailable; versioning information limited
Warning: git information unavailable; versioning information limited
Warning: git information unavailable; versioning information limited
rm: cannot remove 'scratch/dsfmt-2.2.3/': No such file or directory
patching file dSFMT.h
Hunk #2 succeeded at 181 (offset 2 lines).
Hunk #3 succeeded at 202 (offset 2 lines).
Hunk #4 succeeded at 220 (offset 2 lines).
Hunk #5 succeeded at 244 (offset 2 lines).
Hunk #6 succeeded at 265 (offset 2 lines).
Hunk #7 succeeded at 284 (offset 2 lines).
Hunk #8 succeeded at 295 (offset 2 lines).
Hunk #9 succeeded at 307 (offset 2 lines).
Hunk #10 succeeded at 318 (offset 2 lines).
Hunk #11 succeeded at 330 (offset 2 lines).
Hunk #12 succeeded at 341 (offset 2 lines).
Hunk #13 succeeded at 353 (offset 2 lines).
Hunk #14 succeeded at 376 (offset 2 lines).
Hunk #15 succeeded at 391 (offset 2 lines).
Hunk #16 succeeded at 407 (offset 2 lines).
Hunk #17 succeeded at 423 (offset 2 lines).
Hunk #18 succeeded at 439 (offset 2 lines).
Hunk #19 succeeded at 449 (offset 2 lines).
Hunk #20 succeeded at 459 (offset 2 lines).
Hunk #21 succeeded at 470 (offset 2 lines).
Hunk #22 succeeded at 483 (offset 2 lines).
Hunk #23 succeeded at 497 (offset 2 lines).
Hunk #24 succeeded at 511 (offset 2 lines).
Hunk #25 succeeded at 520 (offset 2 lines).
Hunk #26 succeeded at 529 (offset 2 lines).
Hunk #27 succeeded at 539 (offset 2 lines).
Hunk #28 succeeded at 549 (offset 2 lines).
Hunk #29 succeeded at 559 (offset 2 lines).
Hunk #30 succeeded at 569 (offset 2 lines).
Hunk #31 succeeded at 579 (offset 2 lines).
Hunk #32 succeeded at 592 (offset 2 lines).
Hunk #33 succeeded at 605 (offset 2 lines).
Hunk #34 succeeded at 618 (offset 2 lines).
Hunk #35 succeeded at 630 (offset 2 lines).
patching file test.c
patching file dSFMT.c
cat: /build/julia-1.5.2/usr/manifest/suitesparse-wrapper: No such file or directory
WARNING: using mismatched version for :
  want
Creating usr/etc/julia/startup.jl
Copying in usr/share/man/man1/julia.1
/build/julia-1.5.2/contrib/install.sh 755 /build/julia-1.5.2/contrib/julia-config.jl /build/julia-1.5.2/usr/share/julia/
PATH="/nix/store/1krkymlcn5yvg71camz6nckrhssqz5f8-gnum4-1.4.18/bin:/nix/store/z23xkm52b6jdpb098sv9h63rxi8zhnwj-which-2.21/bin:/nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/bin:/nix/store/rxjkdqgziqgy71yj7k6j65by8dzp6z84-gfortran-wrapper-9.3.0/bin:/nix/store/h770niqkf08ksgm0n6a271kc21w95b13-binutils-wrapper-2.31.1/bin:/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin:/nix/store/kbysa4xpmn0013bvplw3fl2i1yydifjc-glibc-2.32-bin/bin:/nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin:/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin:/nix/store/r9djcvv9hh6cma006jxlcz3xljz7zck0-cmake-3.18.2/bin:/nix/store/qza56yd923g39sbnn6gn5xh3awrz4lfl-patchelf-0.12/bin:/nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin:/nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/bin:/nix/store/kbysa4xpmn0013bvplw3fl2i1yydifjc-glibc-2.32-bin/bin:/nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin:/nix/store/vcxly22i1csi2xbjyjvsn6vk19cf5lnw-pcre2-10.35-dev/bin:/nix/store/m2qy16xk9cn5yprqm3a09ik8cxyv3igr-pcre2-10.35-bin/bin:/nix/store/xwa3yfa0zxy5zs914pq9wa3rsj310yn9-mbedtls-2.16.3/bin:/nix/store/bnqwzn3ywfxq2kn4l4s2c68jnbx2ilbg-curl-7.72.0-dev/bin:/nix/store/19k826d182q6a3k2ply1wrsb2knimsz4-nghttp2-1.41.0-bin/bin:/nix/store/8ry6c2r2dl5v9v45dvk7mgxh6416ckn7-libkrb5-1.18-dev/bin:/nix/store/vl9drphppxnxjwkfkr7sijh4d0gvcg3n-libkrb5-1.18/bin:/nix/store/wp81dnxgrpi4lgy20r82kfg9nwrmypkm-openssl-1.1.1g-bin/bin:/nix/store/vcvcpdn0bspcl722qkwp2s72wws9gw7s-curl-7.72.0-bin/bin:/nix/store/qza56yd923g39sbnn6gn5xh3awrz4lfl-patchelf-0.12/bin:/nix/store/jw0gpz7s9y8jbxp7h36pr7sj72bssm45-p7zip-17.01/bin:/nix/store/jqvbvnyl82c0zdiwl12spr2qh9hs1im6-llvm-8.0.1/bin:/nix/store/3gxpdac17sbrxmc7iv3dfsw5pskdllrz-ncurses-6.2-dev/bin:/nix/store/jxk39sgwpfnsfb00dsff5p96mxaj6m33-ncurses-6.2/bin:/nix/store/8ard3kjhyhqbp3ylxa7djfhndqfybbi8-xz-5.2.5-bin/bin:/nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin:/nix/store/ny7vshs45d5k193ql3b51dak0hjwwqc2-findutils-4.7.0/bin:/nix/store/1avv8qnga55v6kyh9bvv72pf1nwhivv7-diffutils-3.7/bin:/nix/store/98an38bw0fwk6a5mickblc0h07jf00vz-gnused-4.8/bin:/nix/store/4crjhnvd8yhk063r7pwxpw6kd8aq0rbv-gnugrep-3.5/bin:/nix/store/ycf3h904fbai22by992pm9a0iwnwyxhp-gawk-5.1.0/bin:/nix/store/3kg5y8qb1fmq7sv77lj7xy5vldx2m9za-gnutar-1.32/bin:/nix/store/qxybvmiq4xksmzy26ivc0hd61c94bln0-gzip-1.10/bin:/nix/store/71w61r13p1pvmgz16106k0ps0k7xpb6m-bzip2-1.0.6.0.1-bin/bin:/nix/store/vc851g6wnyyykb5jxgbal3whi5495xia-gnumake-4.3/bin:/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin:/nix/store/p7g6l88dl48fjx41qb628sh72vpv1v0h-patch-2.7.6/bin:/nix/store/8ard3kjhyhqbp3ylxa7djfhndqfybbi8-xz-5.2.5-bin/bin:/build/julia-1.5.2/usr/tools" PATCHELF="patchelf" FC="gfortran -m64" /build/julia-1.5.2/contrib/fixup-libgfortran.sh --verbose /build/julia-1.5.2/usr/lib
Discovered traces of libgfortran within
Got SONAMES of
Warning: git information unavailable; versioning information limited
    PERL base/pcre_h.jl
    PERL base/errno_h.jl
    PERL base/build_h.jl.phony
    PERL base/file_constants.jl
make[1]: *** No rule to make target '/build/julia-1.5.2/usr/include/uv/errno.h', needed by 'uv_constants.jl'.  Stop.
make: *** [Makefile:66: julia-base] Error 2
builder for '/nix/store/w8z1i4130m7jhqnllzgpfbpbspq91k87-julia-1.5.2.drv' failed with exit code 2
error: build of '/nix/store/w8z1i4130m7jhqnllzgpfbpbspq91k87-julia-1.5.2.drv' failed

01:38:56|~/config|master⚡*
```
