From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xnu: update and restructure
Date: Sat, 06 Feb 2021 06:35:41 +0000
Message-ID: <110840.c774410225@nixpkgs.nixlore.dev>
In-Reply-To: <110840@nixpkgs.nixlore.dev>
References: <110840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110840#issuecomment-774410225
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv build failure:
```
building '/nix/store/djb0wihi87bm6677jjy9jr00s83dwn0w-libc++abi-7.1.0.drv'...
building '/nix/store/wim1fc280lby704qdkviprvqbkixr486-libiconv-50.drv'...
building '/nix/store/yii1whm14cqbnpylgpi1b06cm6wkf2g2-expand-response-params.drv'...
building '/nix/store/gp8w5ryzglbq9swbndbl2r8kfg6ixj31-pcre-8.44.drv'...
building '/nix/store/y0yjxpwbg60vv43kr89b5bwrf693a7hy-texinfo-6.7.drv'...
unpacking sources
unpacking sources
unpacking sources
unpacking sources
unpacking source archive /nix/store/fkhcwf3vy1bbb5c5d2aky2bxpxf0wa7d-libiconv-50.tar.gz
unpacking source archive /nix/store/zpf0j0qqw8bhm1knfr1x29zzq8pc85wj-pcre-8.44.tar.bz2
unpacking source archive /nix/store/p1fp0amkcrkgax7nnw22snnxil4akngv-libcxxabi-7.1.0.src.tar.xz
patching sources
configuring
no configure script, doing nothing
building
unpacking sources
unpacking source archive /nix/store/qz3xm3v88flpwpsa06czmj3jzn01z9bx-texinfo-6.7.tar.xz
source root is libcxxabi-7.1.0.src
unpacking source archive /nix/store/l3q1583896dzv9x4pjak17mm7w37dxwm-libcxx-7.1.0.src.tar.xz
source root is libiconv-50
setting SOURCE_DATE_EPOCH to timestamp 1445557872 of file libiconv-50/libiconv/lib/loop_unicode.h
patching sources
configuring
fixing libtool script ./build-aux/ltmain.sh
fixing libtool script ./libcharset/build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/8sx1aknfsj8mw5q89jnpyxxmzcng6q0q-libiconv-50 --disable-static --enable-shared
source root is pcre-8.44
In file included from expand-response-params.c:3:
/nix/store/4xa22msw94rmm6knhpdbfvnb77m4gz5f-Libsystem-1238.60.2/include/stdio.h:242:81: error: expected function body after function declarator
FILE    *fopen(const char * __restrict __filename, const char * __restrict __mode) __DARWIN_ALIAS_STARTING(__MAC_10_6, __IPHONE_2_0, __DARWIN_ALIAS(fopen));
                                                                                   ^
/nix/store/4xa22msw94rmm6knhpdbfvnb77m4gz5f-Libsystem-1238.60.2/include/sys/cdefs.h:654:53: note: expanded from macro '__DARWIN_ALIAS_STARTING'
#define __DARWIN_ALIAS_STARTING(_mac, _iphone, x)   __DARWIN_ALIAS_STARTING_MAC_##_mac(x)
                                                    ^
<scratch space>:261:1: note: expanded from here
__DARWIN_ALIAS_STARTING_MAC___MAC_10_6
^
In file included from expand-response-params.c:3:
/nix/store/4xa22msw94rmm6knhpdbfvnb77m4gz5f-Libsystem-1238.60.2/include/stdio.h:303:33: error: expected function body after function declarator
FILE    *fdopen(int, const char *) __DARWIN_ALIAS_STARTING(__MAC_10_6, __IPHONE_2_0, __DARWIN_ALIAS(fdopen));
                                   ^
/nix/store/4xa22msw94rmm6knhpdbfvnb77m4gz5f-Libsystem-1238.60.2/include/sys/cdefs.h:654:53: note: expanded from macro '__DARWIN_ALIAS_STARTING'
#define __DARWIN_ALIAS_STARTING(_mac, _iphone, x)   __DARWIN_ALIAS_STARTING_MAC_##_mac(x)
                                                    ^
<scratch space>:266:1: note: expanded from here
__DARWIN_ALIAS_STARTING_MAC___MAC_10_6
^
In file included from expand-response-params.c:3:
/nix/store/4xa22msw94rmm6knhpdbfvnb77m4gz5f-Libsystem-1238.60.2/include/stdio.h:325:41: error: expected function body after function declarator
FILE    *popen(const char *, const char *) __DARWIN_ALIAS_STARTING(__MAC_10_6, __IPHONE_2_0, __DARWIN_ALIAS(popen)) __swift_unavailable_on("Use posix_spawn APIs or NSTask instead.", "Process spawning is unavailable.");
                                           ^
/nix/store/4xa22msw94rmm6knhpdbfvnb77m4gz5f-Libsystem-1238.60.2/include/sys/cdefs.h:654:53: note: expanded from macro '__DARWIN_ALIAS_STARTING'
#define __DARWIN_ALIAS_STARTING(_mac, _iphone, x)   __DARWIN_ALIAS_STARTING_MAC_##_mac(x)
                                                    ^
<scratch space>:268:1: note: expanded from here
__DARWIN_ALIAS_STARTING_MAC___MAC_10_6
^
setting SOURCE_DATE_EPOCH to timestamp 1581528922 of file pcre-8.44/config.h.generic
expand-response-params.c:49:38: warning: implicitly declaring library function 'fopen' with type 'FILE *(const char *, const char *)' (aka 'struct __sFILE *(const char *, const char *)') [-Wimplicit-function-declaration]
    if (arg->data[0] != '@' || !(f = fopen(&arg->data[1], "r"))) {
                                     ^
expand-response-params.c:49:38: note: include the header <stdio.h> or explicitly provide a declaration for 'fopen'
1 warning and 3 errors generated.
patching sources
applying patch /nix/store/m2qc8a9c4yr5xmqck50fpzzwzpqggbbw-stacksize-detection.patch
builder for '/nix/store/yii1whm14cqbnpylgpi1b06cm6wkf2g2-expand-response-params.drv' failed with exit code 1
cannot build derivation '/nix/store/ypg2b9bhcx7yx95pf5j883mh8v4b16vr-binutils-wrapper-2.35.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m6gwv01ksrf48cz8x78s35269avm5xfk-bootstrap-stage0-clang-wrapper-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gfn770l0dbs1mdsdm7g0w52ixx7ffnfm-bootstrap-stage3-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/shd40lpir947gh33hi68x1fdxxlri8cy-bootstrap-stage3-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/33v0w0w37yjqp2nikmwqhi5c5lasbs3n-bash-4.4-p23.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k47ikmhjj7cmh6yhsl7p2290f8crwabf-bzip2-1.0.6.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i3xxsb4pmvs7j845gfk2n35nb46rr5iz-clang-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/akchgz5a3qjkgl26v8k8fh8hs1r2si2w-clang-wrapper-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8iv1b7zl0wjp1a16aa0ybnqn5myka33h-compiler-rt-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hf1zaygskd1k0jh47b3q1p3v7k63k055-coreutils-8.32.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nddqpr820zw68j3md0dz6p579zgg6y8j-diffutils-3.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zirlw9fypkh83sgghr2r6y6ilzvchz5z-ed-1.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cmab8aqg3dp9f6qzm7vj5lwy2kq7wm2p-findutils-4.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3609kk2axwpz6ag70qkgcc4pakv2crzr-gawk-5.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wh6hasfg06dzxp54w0cd8kmwavh32q1p-gmp-6.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f722qvba7d5phmvcapxrphplxcs6ij6a-gnugrep-3.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/338n8lvfd6a06ypgl4bgj4sz2311p097-gnumake-4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m8g218216jl2gw2q27l9xvjpw7g42lx3-gnused-4.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/swgdq5dgrm6h5fv884rknkv252i4iv0l-gzip-1.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xij03ikr8nc1v1274hmd3z72xyh9rf9p-libffi-3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0v3rbb1xwsrxzd13yx09g2zy6c8rs4c0-libxml2-2.9.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/drd1xympdbij68vf6kxm4bdcsmwrdgsi-llvm-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8y8286k3w6wbsh0gn0kljig0s5ryffrk-ncurses-6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z2i0pv4fzxp41dzrianhn7pxgmwa0yrv-patch-2.7.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ssamw6iywr1aa49gb9sk4yk5yxzx1712-pcre-8.44.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8inp724bhjjbwabpa3s8dn6vnb9axndz-swift-corefoundation.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vm69ih3qlpx7zwrgx7h4nx1z2bdj84ln-xz-5.2.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9i4jn20vhy0vh0l0v9q41p5xyij9qpvq-zlib-1.2.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hlzy2nhzpdirm5rwdn0b6akallpx9dqi-stdenv-darwin.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hlzy2nhzpdirm5rwdn0b6akallpx9dqi-stdenv-darwin.drv' failed
```
