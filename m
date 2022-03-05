From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.10.0 -> 0.11.1
Date: Sat, 05 Mar 2022 08:11:29 +0000
Message-ID: <162058.c1059718397@nixpkgs.nixlore.dev>
In-Reply-To: <162058@nixpkgs.nixlore.dev>
References: <162058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162058#issuecomment-1059718397
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both failures do look unrelated, can you check if they occur without the lowdown upgrade?

> On 4. Mar 2022, at 19:08, Sergei Trofimovich ***@***.***> wrote:
> 
> ﻿
> Failure details:
> 
> $ nix log /nix/store/vi4wy9vl5sxjsk1vdyyys3qphvik3a35-nix-plugins-8.0.0.drv | tail -n 20
> building
> build flags: -j16 -l16 SHELL=/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash
> [ 50%] Building CXX object CMakeFiles/nix-extra-builtins.dir/extra-builtins.cc.o
> /build/source/extra-builtins.cc: In function 'void extraBuiltins(nix::EvalState&, const nix::Pos&, nix::Value**, nix::Value&)':
> /build/source/extra-builtins.cc:45:19: error: 'class nix::EvalState' has no member named 'mkAttrs'
>    45 |             state.mkAttrs(*arg, 2);
>       |                   ^~~~~~~
> /build/source/extra-builtins.cc:57:9: error: 'mkApp' was not declared in this scope
>    57 |         mkApp(v, *fun, *arg);
>       |         ^~~~~
> /build/source/extra-builtins.cc:62:9: error: 'mkNull' was not declared in this scope
>    62 |         mkNull(v);
>       |         ^~~~~~
> /build/source/extra-builtins.cc: In function 'void cflags(nix::EvalState&, const nix::Pos&, nix::Value**, nix::Value&)':
> /build/source/extra-builtins.cc:72:11: error: 'class nix::EvalState' has no member named 'mkAttrs'
>    72 |     state.mkAttrs(v, 3);
>       |           ^~~~~~~
> make[2]: *** [CMakeFiles/nix-extra-builtins.dir/build.make:76: CMakeFiles/nix-extra-builtins.dir/extra-builtins.cc.o] Error 1
> make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/nix-extra-builtins.dir/all] Error 2
> make: *** [Makefile:136: all] Error 2
> $ nix log /nix/store/fxkdjbbz7wp3ykpa5ld27sqd7khdcs1m-nix-doc-0.5.2.drv | tail -n 20
>   cargo:warning=plugin.cpp:46:9: error: 'mkNull' was not declared in this scope
>   cargo:warning=   46 |         mkNull(v);
>   cargo:warning=      |         ^~~~~~
>   cargo:warning=plugin.cpp:49:9: error: 'mkString' was not declared in this scope
>   cargo:warning=   49 |         mkString(v, doc);
>   cargo:warning=      |         ^~~~~~~~
>   cargo:warning=plugin.cpp: In function 'void prim_printDoc(nix::EvalState&, const nix::Pos&, nix::Value**, nix::Value&)':
>   cargo:warning=plugin.cpp:74:5: error: 'mkNull' was not declared in this scope
>   cargo:warning=   74 |     mkNull(v);
>   cargo:warning=      |     ^~~~~~
>   exit status: 1
> 
>   --- stderr
> 
> 
>   error occurred: Command "/nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/c++" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-shared" "-Wall" "-Wextra" "-std=c++17" "-isystem" "/nix/store/l5rwizpl3g5iwm3k893bhnr8phqg2hch-nix-2.6.1-dev/include/nix" "-isystem" "/nix/store/hrw0nskq4rd42bvnca3h6fh65f8wn1y0-boehm-gc-8.0.6-dev/include" "-L\"/nix/store/f9zspskb0vjpxpw28bzsz7xpbsz2n320-nix-2.6.1/lib\"" "-L\"/nix/store/i5fv5cd3q3gljyhjq1axcpcv8z4ps068-boehm-gc-8.0.6/lib\"" "-lnixexpr" "-lnixstore" "-lnixutil" "-lgc" "-lpthread" "-ldl" "-isystem" "/nix/store/l5rwizpl3g5iwm3k893bhnr8phqg2hch-nix-2.6.1-dev/include/nix" "-L\"/nix/store/f9zspskb0vjpxpw28bzsz7xpbsz2n320-nix-2.6.1/lib\"" "-lnixstore" "-lnixutil" "-isystem" "/nix/store/l5rwizpl3g5iwm3k893bhnr8phqg2hch-nix-2.6.1-dev/include/nix" "-L\"/nix/store/f9zspskb0vjpxpw28bzsz7xpbsz2n320-nix-2.6.1/lib\"" "-lnixmain" "-DNIX_2_4_0" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/build/nix-doc-plugin-497da909487a3b2d/out/plugin.o" "-c" "plugin.cpp" with args "c++" did not execute successfully (status code exit status: 1).
> 
> 
> warning: build failed, waiting for other jobs to finish...
> error: build failed
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because you authored the thread.
