From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Mon, 10 Jul 2023 15:25:44 +0000
Message-ID: <229810.rc1258434975@nixpkgs.nixlore.dev>
In-Reply-To: <229810.rc1246671584@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.rc1246671584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1258434975
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -49,15 +113,19 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
> [...]
>  
> -  CXXFLAGS = [
> -    "-I${lib.getDev utf8cpp}/include/utf8cpp"
> -    "-I${lib.getDev cxx-rs}/include"
> -  ];
> +  preConfigure = ''
> +    export CFLAGS="-pipe -O3 -Wno-unknown-warning-option"
> +    export CXXFLAGS="-pipe -O3 -Wno-unknown-warning-option -I${lib.getDev utf8cpp}/include/utf8cpp -I${lib.getDev cxx-rs}/include"

If I comment out the `preConfigure` section:
```
zcash> Options used to compile and link:
zcash>   with wallet   = yes
zcash>   with zmq      = yes
zcash>   with test     = no
zcash>   use asm       = yes
zcash>   sanitizers    =
zcash>   debug enabled = no
zcash>   gprof enabled = no
zcash>   werror        = yes
zcash>   target os     = linux
zcash>   build os      =
zcash>   CC            = clang
zcash>   CFLAGS        = -g -O2
zcash>   CPPFLAGS      =   -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2  -DHAVE_BUILD_INFO -D__STDC_FORMAT_MACROS
zcash>   CXX           = clang++ -std=c++17
zcash>   CXXFLAGS      =  -g  -Wformat -Wformat-security -Wstack-protector -fstack-protector-all -Wthread-safety-analysis  -Werror  -g -O2 -fwrapv -fno-strict-aliasing
zcash>   LDFLAGS       = -pthread  -Wl,-z,relro -Wl,-z,now -pie
zcash>   ARFLAGS       = cr
zcash> configurePhase completed in 36 seconds
...
zcash>   CXX      libbitcoin_server_a-dbwrapper.o
zcash> error: unknown warning option '-Wgnu-line-marker'; did you mean '-Wgnu-case-range'? [-Werror,-Wunknown-warning-option]
zcash> error: unknown warning option '-Wgnu-line-marker'; did you mean '-Wgnu-case-range'? [-Werror,-Wunknown-warning-option]
zcash> error: unknown warning option '-Wgnu-null-pointer-arithmetic'; did you mean '-Wnull-pointer-arithmetic'? [-Werror,-Wunknown-warning-option]
...
zcash> make[3]: *** [Makefile:5796: libbitcoin_server_a-asyncrpcqueue.o] Error 1
zcash> make[3]: *** [Makefile:5908: libbitcoin_server_a-init.o] Error 1
zcash> make[3]: *** [Makefile:5866: libbitcoin_server_a-experimental_features.o] Error 1
zcash> make[3]: Leaving directory '/tmp/nix-build-zcash-5.6.1.drv-0/source/src'
zcash> make[2]: *** [Makefile:9163: all-recursive] Error 1
zcash> make[2]: Leaving directory '/tmp/nix-build-zcash-5.6.1.drv-0/source/src'
zcash> make[1]: *** [Makefile:2901: all] Error 2
zcash> make[1]: Leaving directory '/tmp/nix-build-zcash-5.6.1.drv-0/source/src'
zcash> make: *** [Makefile:647: all-recursive] Error 1
```
