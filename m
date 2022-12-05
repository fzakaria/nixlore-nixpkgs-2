From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2021.0 -> 2022.4
Date: Mon, 05 Dec 2022 14:24:15 +0000
Message-ID: <204643.c1337457474@nixpkgs.nixlore.dev>
In-Reply-To: <204643@nixpkgs.nixlore.dev>
References: <204643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204643#issuecomment-1337457474
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running the `nixpkgs-review` tests now and it triggers at least one error:
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/luke/.cache/nixpkgs-review/rev-059fb3863bf3ceb1f670ee70919db7a9260cf8fc/build.nix
error: builder for '/nix/store/42067yf747jk431c894gr33wx43wxnik-Install_NDI_SDK_v5_Linux.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   https://ndi.tv/sdk/
       >
       > Once you have downloaded the file, please use the following command and
       > re-run the installation:
       >
       >   $ nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/42067yf747jk431c894gr33wx43wxnik-Install_NDI_SDK_v5_Linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/6cgqb4cxx965xfnjc8hldxiilsqkrfkg-ndi-5.5.2.drv' failed to build
error: builder for '/nix/store/dmkh55cwg4jb24g0bm2sayb36pd1jyq4-libplacebo-4.208.0.drv' failed with exit code 1;
       last 10 log lines:
       > [48/52] Compiling C object src/libplacebo.so.208.p/opengl_gpu_pass.c.o
       > [49/52] Compiling C object src/libplacebo.so.208.p/renderer.c.o
       > [50/52] Compiling C object src/libplacebo.so.208.p/opengl_gpu_tex.c.o
       > [51/52] Compiling C++ object src/libplacebo.so.208.p/glsl_glslang.cc.o
       > FAILED: src/libplacebo.so.208.p/glsl_glslang.cc.o
       > g++ -Isrc/libplacebo.so.208.p -Isrc -I../src -Isrc/include -I../src/include -I/nix/store/ikskca898mvi478hi39d6yc48q904r26-libunwind-1.6.2-dev/include -I/nix/store/ynx9hdg43s6r0cydr8wik1p3w8i48vri-lcms2-2.13.1-dev/include -I/nix/store/a4fawsb30s0fxfs98m49p0zlhs80wwyb-shaderc-2022.4-dev/include -I/nix/store/549gxgwk3paa3sdb53xy67k4lc1cbf61-vulkan-headers-1.3.231.0/include -I/nix/store/xh2m4kkvkh6hfzwscmcpsddnflnkq1x8-libepoxy-1.5.10-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -Wextra -std=c++11 -Wundef -Wshadow -Wparentheses -Wpointer-arith -fvisibility=hidden -fPIC -pthread -MD -MQ src/libplacebo.so.208.p/glsl_glslang.cc.o -MF src/libplacebo.so.208.p/glsl_glslang.cc.o.d -o src/libplacebo.so.208.p/glsl_glslang.cc.o -c ../src/glsl/glslang.cc
       > ../src/glsl/glslang.cc:224:1: error: cannot convert '<brace-enclosed initializer list>' to 'int' in initialization
       >   224 | };
       >       | ^
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/dmkh55cwg4jb24g0bm2sayb36pd1jyq4-libplacebo-4.208.0.drv'.
```
