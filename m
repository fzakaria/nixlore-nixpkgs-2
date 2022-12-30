From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shaderc: 2021.0 -> 2022.4
Date: Fri, 30 Dec 2022 13:49:48 +0000
Message-ID: <206756.c1367928780@nixpkgs.nixlore.dev>
In-Reply-To: <206756@nixpkgs.nixlore.dev>
References: <206756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206756#issuecomment-1367928780
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libplacebo seems to fail to build here:
```console
error: builder for '/nix/store/9zfpczw05l9r22vbqayyq43j1lghnhjn-libplacebo-4.208.0.drv' failed with exit code 1;
       last 10 log lines:
       > [48/52] Compiling C object src/libplacebo.so.208.p/opengl_utils.c.o
       > [49/52] Compiling C object src/libplacebo.so.208.p/opengl_gpu_tex.c.o
       > [50/52] Compiling C object src/libplacebo.so.208.p/opengl_gpu_pass.c.o
       > [51/52] Compiling C++ object src/libplacebo.so.208.p/glsl_glslang.cc.o
       > FAILED: src/libplacebo.so.208.p/glsl_glslang.cc.o
       > g++ -Isrc/libplacebo.so.208.p -Isrc -I../src -Isrc/include -I../src/include -I/nix/store/862ndg8ph789sqyszqkdw2ginylf285x-libunwind-1.6.2-dev/include -I/nix/store/52sbwxkfdiyr0dvv0nanz618p6vkk1f6-lcms2-2.13.1-dev/include -I/nix/store/ph180wkgklhfj5wazjna16s8hmc8y4ns-shaderc-2022.4-dev/include -I/nix/store/bszqaw7ycydvqffylvr0va0van0hi0is-vulkan-headers-1.3.231.0/include -I/nix/store/6hxd0x3d1nkkyara7w8aq5sv3pj5ra8a-libepoxy-1.5.10-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -Wextra -std=c++11 -Wundef -Wshadow -Wparentheses -Wpointer-arith -fvisibility=hidden -fPIC -pthread -MD -MQ src/libplacebo.so.208.p/glsl_glslang.cc.o -MF src/libplacebo.so.208.p/glsl_glslang.cc.o.d -o src/libplacebo.so.208.p/glsl_glslang.cc.o -c ../src/glsl/glslang.cc
       > ../src/glsl/glslang.cc:224:1: error: cannot convert '<brace-enclosed initializer list>' to 'int' in initialization
       >   224 | };
       >       | ^
       > ninja: build stopped: subcommand failed.
```
