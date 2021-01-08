From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv (libplacebo) does not build on the latest rev of nixos-unstable
Date: Fri, 08 Jan 2021 17:26:16 +0000
Message-ID: <108796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108796
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On nixpkgs rev `f211631c1cb3e94828c7650b5d12c1e5a89e0e16`, `libplacebo` does not build.

**To Reproduce**
`nix-shell -p mpv --pure`
```
building
build flags: -j8 -l8
[24/44] Compiling C++ object src/libplacebo.so.72.p/glsl_glslang.cc.oK[Kgen.c.o
FAILED: src/libplacebo.so.72.p/glsl_glslang.cc.o 
g++ -Isrc/libplacebo.so.72.p -Isrc -I../src -I../src/include -I../src/include/dummy -I../subprojects/xtalloc/include -I../subprojects/bstr/include -I/nix/store/zdw72aaz9zf2q4rqg3qdrha320mnddz5-lcms2-2.11-dev/include -I/nix/store/n3d8q3h7qdmx2zy2yxwn8zxjx6l9rsh0-vulkan-loader-1.2.162.0-dev/include -I/nix/store/azwvk8yg6n4pwjbhfgajfywrmj4vhx8f-epoxy-1.5.4-dev/include -I/usr/include/glslang -I/nix/store/50fq4bhc10fxsy5h47d908rr0yi1yyz5-libplacebo-2.72.2/include/glslang -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -Wextra -std=c++11 -Wundef -Wshadow -Wparentheses -Wpointer-arith -fvisibility=hidden -fPIC -pthread -MD -MQ src/libplacebo.so.72.p/glsl_glslang.cc.o -MF src/libplacebo.so.72.p/glsl_glslang.cc.o.d -o src/libplacebo.so.72.p/glsl_glslang.cc.o -c ../src/glsl/glslang.cc../src/glsl/glslang.cc:29:10: fatal error: SPIRV/GlslangToSpv.h: No such file or directory
   29 | #include <SPIRV/GlslangToSpv.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[31/44] Compiling C object src/libplacebo.so.72.p/shaders_custom.c.o
ninja: build stopped: subcommand failed.
error: --- Error --- nix-daemon
builder for '/nix/store/169s5i8v24bmi25dpg7wkd2v3yxdkdcn-libplacebo-2.72.2.drv' failed with exit code 1; last 10 log lines:
  build flags: -j8 -l8
  [24/44] Compiling C++ object src/libplacebo.so.72.p/glsl_glslang.cc.oK[Kgen.c.o
  FAILED: src/libplacebo.so.72.p/glsl_glslang.cc.o 
  g++ -Isrc/libplacebo.so.72.p -Isrc -I../src -I../src/include -I../src/include/dummy -I../subprojects/xtalloc/include -I../subprojects/bstr/include -I/nix/store/zdw72aaz9zf2q4rqg3qdrha320mnddz5-lcms2-2.11-dev/include -I/nix/store/n3d8q3h7qdmx2zy2yxwn8zxjx6l9rsh0-vulkan-loader-1.2.162.0-dev/include -I/nix/store/azwvk8yg6n4pwjbhfgajfywrmj4vhx8f-epoxy-1.5.4-dev/include -I/usr/include/glslang -I/nix/store/50fq4bhc10fxsy5h47d908rr0yi1yyz5-libplacebo-2.72.2/include/glslang -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -Wextra -std=c++11 -Wundef -Wshadow -Wparentheses -Wpointer-arith -fvisibility=hidden -fPIC -pthread -MD -MQ src/libplacebo.so.72.p/glsl_glslang.cc.o -MF src/libplacebo.so.72.p/glsl_glslang.cc.o.d -o src/libplacebo.so.72.p/glsl_glslang.cc.o -c ../src/glsl/glslang.cc
  ../src/glsl/glslang.cc:29:10: fatal error: SPIRV/GlslangToSpv.h: No such file or directory
     29 | #include <SPIRV/GlslangToSpv.h>
        |          ^~~~~~~~~~~~~~~~~~~~~~
  compilation terminated.
  [31/44] Compiling C object src/libplacebo.so.72.p/shaders_custom.c.o
  ninja: build stopped: subcommand failed.
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/mm6rf2id72gyx3gn0y1659n9174hn3p1-mpv-0.33.0.drv' failed to build
error: --- Error ----------------------------------------------------------------------------- nix-shell1 dependencies of derivation '/nix/store/y74l5sdayl6xzw95ziy2dg8gfj8iynv8-mpv-with-scripts-0.33.0.drv' failed to build
```
**Expected behavior**
A successful build.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.4-gnu, NixOS, 21.03pre261529.d9dba88d08a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-21.03pre262020.f211631c1cb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108796
