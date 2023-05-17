From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vulkan-tools fails to cross-compile
Date: Wed, 17 May 2023 19:34:25 +0000
Message-ID: <232484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232484
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I'm trying to cross compile `vulkan-tools` (`x86_64-linux.pkgsCross.riscv64.vulkan-tools`).

It seems that it uses the wrong `wayland-scanner` and `glslvalidator` due to how it tries to discover the binaries.

AFAICT, it uses pkg-config, which I'm guessing means it's picking up `glslang` and `wayland` from `buildInputs` rather than the ones (that I added) to `nativeBuildInputs`.

It also seems, however, that upstream is using Bazel now, so I don't know how much help they'll be versus telling us to build with Bazel? But maybe not.

Anyway, I don't have time to look into broken C build systems, but I wanted to file this before I forgot.

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ri4qf2l7qc6my2flpzknqpvckg6r5m1j-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/3aqxkf79kcwqcpzcv85l4mpj2bcpbf5j-use-nix-moltenvk.patch
patching file cube/CMakeLists.txt
Hunk #1 succeeded at 262 (offset 5 lines).
Hunk #2 succeeded at 305 (offset 10 lines).
patching file cube/macOS/cube/cube.cmake
patching file cube/macOS/cubepp/cubepp.cmake
patching file mac_common.cmake
patching file vulkaninfo/CMakeLists.txt
Hunk #1 succeeded at 141 (offset 5 lines).
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/share/doc/Vulkan-Tools -DCMAKE_INSTALL_INFODIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/include -DCMAKE_INSTALL_SBINDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/305kd960cwabaf0akamb7d280m81ka52-riscv64-unknown-linux-gnu-stage-final-gcc-wrapper-12.2.0/bin/riscv64-unknown-linux-gnu-strip -DCMAKE_RANLIB=/nix/store/305kd960cwabaf0akamb7d280m81ka52-riscv64-unknown-linux-gnu-stage-final-gcc-wrapper-12.2.0/bin/riscv64-unknown-linux-gnu-ranlib -DCMAKE_AR=/nix/store/305kd960cwabaf0akamb7d280m81ka52-riscv64-unknown-linux-gnu-stage-final-gcc-wrapper-12.2.0/bin/riscv64-unknown-linux-gnu-ar -DCMAKE_C_COMPILER=riscv64-unknown-linux-gnu-gcc -DCMAKE_CXX_COMPILER=riscv64-unknown-linux-gnu-g++ -DCMAKE_INSTALL_PREFIX=/nix/store/bzam70z7kilvwa1g6l3w00cracilg6kd-vulkan-tools-riscv64-unknown-linux-gnu-1.3.249 -DBUILD_ICD=OFF -DCMAKE_INSTALL_RPATH=/nix/store/d2lpiyiymd29sjaggapv95sq9zadkq7r-vulkan-loader-riscv64-unknown-linux-gnu-1.3.249/lib -Wno-dev -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=riscv64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64 
-- The C compiler identification is GNU 12.2.0
-- The CXX compiler identification is GNU 12.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/305kd960cwabaf0akamb7d280m81ka52-riscv64-unknown-linux-gnu-stage-final-gcc-wrapper-12.2.0/bin/riscv64-unknown-linux-gnu-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/305kd960cwabaf0akamb7d280m81ka52-riscv64-unknown-linux-gnu-stage-final-gcc-wrapper-12.2.0/bin/riscv64-unknown-linux-gnu-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using find_package to locate Vulkan
-- Found Vulkan: /nix/store/d2lpiyiymd29sjaggapv95sq9zadkq7r-vulkan-loader-riscv64-unknown-linux-gnu-1.3.249/lib/libvulkan.so  
-- Vulkan FOUND = TRUE
-- Vulkan Lib Dir = /nix/store/d2lpiyiymd29sjaggapv95sq9zadkq7r-vulkan-loader-riscv64-unknown-linux-gnu-1.3.249/lib
-- Vulkan Lib = /nix/store/d2lpiyiymd29sjaggapv95sq9zadkq7r-vulkan-loader-riscv64-unknown-linux-gnu-1.3.249/lib/libvulkan.so
[0mWARNING: VulkanTools_generated_source target requires python 3[0m
-- Using cmake find_program to look for glslangValidator
-- Found PkgConfig: /nix/store/9ypixqvk8n5wj59qxjx7hx1am1q1fzb1-riscv64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/riscv64-unknown-linux-gnu-pkg-config (found version "0.29.2") 
-- Found WAYLAND_CLIENT: /nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-client.so  
-- Found WAYLAND_SERVER: /nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-server.so  
-- Found WAYLAND_EGL: /nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-egl.so  
-- Found WAYLAND_CURSOR: /nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-cursor.so  
-- Found WAYLAND: /nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-client.so;/nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-server.so;/nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-egl.so;/nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-cursor.so  
-- Found WAYLAND: /nix/store/9j1b8r758n73m7qr4jznfgsmbwxa6vxa-wayland-riscv64-unknown-linux-gnu-1.22.0-bin/bin/wayland-scanner  
-- Checking for module 'wayland-protocols'
--   Found wayland-protocols, version 1.31
-- Found WAYLAND: //nix/store/csdd9hdvm6lll28firky4clgbyii47m4-wayland-protocols-riscv64-unknown-linux-gnu-1.31/share/wayland-protocols  
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - found
-- Found WAYLAND: /nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-client.so;/nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-server.so;/nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-egl.so;/nix/store/x3f8ga42w9psybs71b14hljdxnchawn0-wayland-riscv64-unknown-linux-gnu-1.22.0/lib/libwayland-cursor.so  
-- Configuring done
-- Generating done
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 SHELL=/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash
[  5%] [34m[1mCompiling cube vertex shader[0m
[ 20%] [34m[1mCompiling cube fragment shader[0m
[ 20%] [34m[1mCompiling cube fragment shader[0m
[ 20%] [34m[1mCompiling cube vertex shader[0m
[ 25%] [34m[1mGenerating xdg-shell protocol dispatch data[0m
[ 30%] [34m[1mCompiling cube fragment shader[0m
[ 35%] [34m[1mCompiling cube vertex shader[0m
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/50afjxsa3sq359fjighf86fci5v9dmzw-glslang-riscv64-unknown-linux-gnu-12.1.0/bin/glslangValidator: cannot execute binary file: Exec format error
make[2]: *** [cube/CMakeFiles/vkcube.dir/build.make:76: cube/cube.vert.inc] Error 126
make[2]: *** Waiting for unfinished jobs....
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/50afjxsa3sq359fjighf86fci5v9dmzw-glslang-riscv64-unknown-linux-gnu-12.1.0/bin/glslangValidator: cannot execute binary file: Exec format error
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/50afjxsa3sq359fjighf86fci5v9dmzw-glslang-riscv64-unknown-linux-gnu-12.1.0/bin/glslangValidator: cannot execute binary file: Exec format error
make[2]: *** [cube/CMakeFiles/vkcube.dir/build.make:82: cube/cube.frag.inc] Error 126
make[2]: *** [cube/CMakeFiles/vkcubepp.dir/build.make:82: cube/cube.frag.inc] Error 126
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:119: cube/CMakeFiles/vkcube.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/9j1b8r758n73m7qr4jznfgsmbwxa6vxa-wayland-riscv64-unknown-linux-gnu-1.22.0-bin/bin/wayland-scanner: cannot execute binary file: Exec format error
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/50afjxsa3sq359fjighf86fci5v9dmzw-glslang-riscv64-unknown-linux-gnu-12.1.0/bin/glslangValidator: cannot execute binary file: Exec format error
make[2]: *** [cube/CMakeFiles/vkcube-wayland.dir/build.make:88: cube/xdg-shell-code.c] Error 126
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [cube/CMakeFiles/vkcubepp.dir/build.make:76: cube/cube.vert.inc] Error 126
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/50afjxsa3sq359fjighf86fci5v9dmzw-glslang-riscv64-unknown-linux-gnu-12.1.0/bin/glslangValidator: cannot execute binary file: Exec format error
make[1]: *** [CMakeFiles/Makefile2:145: cube/CMakeFiles/vkcubepp.dir/all] Error 2
make[2]: *** [cube/CMakeFiles/vkcube-wayland.dir/build.make:82: cube/cube.frag.inc] Error 126
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/50afjxsa3sq359fjighf86fci5v9dmzw-glslang-riscv64-unknown-linux-gnu-12.1.0/bin/glslangValidator: cannot execute binary file: Exec format error
make[2]: *** [cube/CMakeFiles/vkcube-wayland.dir/build.make:76: cube/cube.vert.inc] Error 126
[ 40%] [34m[1mGenerating xdg-decoration protocol header[0m
[ 45%] [34m[1mGenerating xdg-decoration protocol dispatch data[0m
[ 50%] [34m[1mGenerating xdg-shell protocol header[0m
[ 55%] [32mBuilding CXX object vulkaninfo/CMakeFiles/vulkaninfo.dir/vulkaninfo.cpp.o[0m
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/9j1b8r758n73m7qr4jznfgsmbwxa6vxa-wayland-riscv64-unknown-linux-gnu-1.22.0-bin/bin/wayland-scanner: cannot execute binary file: Exec format error
make[2]: *** [cube/CMakeFiles/vkcube-wayland.dir/build.make:106: cube/xdg-decoration-client-header.h] Error 126
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/9j1b8r758n73m7qr4jznfgsmbwxa6vxa-wayland-riscv64-unknown-linux-gnu-1.22.0-bin/bin/wayland-scanner: cannot execute binary file: Exec format error
make[2]: *** [cube/CMakeFiles/vkcube-wayland.dir/build.make:100: cube/xdg-decoration-code.c] Error 126
/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash: line 1: /nix/store/9j1b8r758n73m7qr4jznfgsmbwxa6vxa-wayland-riscv64-unknown-linux-gnu-1.22.0-bin/bin/wayland-scanner: cannot execute binary file: Exec format error
make[2]: *** [cube/CMakeFiles/vkcube-wayland.dir/build.make:94: cube/xdg-shell-client-header.h] Error 126
make[1]: *** [CMakeFiles/Makefile2:171: cube/CMakeFiles/vkcube-wayland.dir/all] Error 2
[ 60%] [32m[1mLinking CXX executable vulkaninfo[0m
[ 60%] Built target vulkaninfo
make: *** [Makefile:136: all] Error 2

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232484
