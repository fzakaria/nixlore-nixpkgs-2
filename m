From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix pkg-config include directory
Date: Mon, 01 Feb 2021 20:09:39 +0000
Message-ID: <108890.c771124880@nixpkgs.nixlore.dev>
In-Reply-To: <108890@nixpkgs.nixlore.dev>
References: <108890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108890#issuecomment-771124880
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really? My build-attempt from `master` seems to fail:

```
$ git clone https://github.com/NixOS/nixpkgs.git
Cloning into 'nixpkgs'...
remote: Enumerating objects: 6, done.
remote: Counting objects: 100% (6/6), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 2299211 (delta 0), reused 1 (delta 0), pack-reused 2299205
Receiving objects: 100% (2299211/2299211), 1.30 GiB | 28.68 MiB/s, done.
Resolving deltas: 100% (1570018/1570018), done.

$ cd nixpkgs

$ git checkout master
Already on 'master'
Your branch is up to date with 'origin/master'.

$ nix-build . -A vulkan-loader
this derivation will be built:
  /nix/store/gxgpbskj0c8sj162bv6kwxy90rpna4jk-vulkan-loader-1.2.162.0.drv
building '/nix/store/gxgpbskj0c8sj162bv6kwxy90rpna4jk-vulkan-loader-1.2.162.0.drv'...
unpacking sources
unpacking source archive /nix/store/sdh237c6x2g4zzdxl67clxajp61qqix6-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/share/doc/Vulkan-Loader -DCMAKE_INSTALL_INFODIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0 -DSYSCONFDIR=/run/opengl-driver/share -DVULKAN_HEADERS_INSTALL_DIR=/nix/store/ymglvisvvs3lnalfsaa3rf91wkj7xyzj-vulkan-headers-1.2.162.0 -DBUILD_WSI_WAYLAND_SUPPORT=ON
-- The C compiler identification is GNU 10.2.0
-- The CXX compiler identification is GNU 10.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/gk099cfff3s1g01adgvsn3957zabppvw-gcc-wrapper-10.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/gk099cfff3s1g01adgvsn3957zabppvw-gcc-wrapper-10.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found VulkanHeaders: /nix/store/ymglvisvvs3lnalfsaa3rf91wkj7xyzj-vulkan-headers-1.2.162.0/include
-- Found VulkanRegistry: /nix/store/ymglvisvvs3lnalfsaa3rf91wkj7xyzj-vulkan-headers-1.2.162.0/share/vulkan/registry
-- Detected Vulkan Version 1.2.162
-- Found PkgConfig: pkg-config (found version "0.29.2")
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Found xcb: /nix/store/36ma3w2s70g7ipalv5xkz86yf745g1ca-libxcb-1.14-dev/include
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
-- Found X11: /nix/store/g34ahr3iz85vjjfdwpsfdwgy3537i5kp-xorgproto-2020.1/include
-- Looking for XOpenDisplay in /nix/store/6y53vmypx0lmd0r43sa8qsd026yqfsmz-libX11-1.7.0/lib/libX11.so;/nix/store/dm9k4ryj2dykk32z560a0mfnlf9c3pb8-libXext-1.3.4/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/6y53vmypx0lmd0r43sa8qsd026yqfsmz-libX11-1.7.0/lib/libX11.so;/nix/store/dm9k4ryj2dykk32z560a0mfnlf9c3pb8-libXext-1.3.4/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
Package libffi was not found in the pkg-config search path.
Perhaps you should add the directory containing `libffi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libffi', required by 'wayland-client', not found
Package libffi was not found in the pkg-config search path.
Perhaps you should add the directory containing `libffi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libffi', required by 'wayland-client', not found
Package libffi was not found in the pkg-config search path.
Perhaps you should add the directory containing `libffi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libffi', required by 'wayland-client', not found
Package libffi was not found in the pkg-config search path.
Perhaps you should add the directory containing `libffi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libffi', required by 'wayland-client', not found
-- Found WAYLAND_CLIENT: /nix/store/w6rq0kfag1yqb3pj0bi9g84nrv9nbckf-wayland-1.18.0/lib/libwayland-client.so
-- Found WAYLAND_SERVER: /nix/store/w6rq0kfag1yqb3pj0bi9g84nrv9nbckf-wayland-1.18.0/lib/libwayland-server.so
-- Found WAYLAND_EGL: /nix/store/w6rq0kfag1yqb3pj0bi9g84nrv9nbckf-wayland-1.18.0/lib/libwayland-egl.so
-- Found WAYLAND_CURSOR: /nix/store/w6rq0kfag1yqb3pj0bi9g84nrv9nbckf-wayland-1.18.0/lib/libwayland-cursor.so
-- Found WAYLAND: /nix/store/w6rq0kfag1yqb3pj0bi9g84nrv9nbckf-wayland-1.18.0/lib/libwayland-client.so;/nix/store/w6rq0kfag1yqb3pj0bi9g84nrv9nbckf-wayland-1.18.0/lib/libwayland-server.so;/nix/store/w6rq0kfag1yqb3pj0bi9g84nrv9nbckf-wayland-1.18.0/lib/libwayland-egl.so;/nix/store/w6rq0kfag1yqb3pj0bi9g84nrv9nbckf-wayland-1.18.0/lib/libwayland-cursor.so
-- Looking for secure_getenv
-- Looking for secure_getenv - found
-- Looking for __secure_getenv
-- Looking for __secure_getenv - not found
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/gk099cfff3s1g01adgvsn3957zabppvw-gcc-wrapper-10.2.0/bin/gcc
-- Looking for cet.h
-- Looking for cet.h - found
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j16 -l16 SHELL=/nix/store/cwnwyy82wrq53820z6yg7869z8dl5s7g-bash-4.4-p23/bin/bash
Scanning dependencies of target asm_offset
[  7%] Building C object loader/CMakeFiles/asm_offset.dir/asm_offset.c.o
[ 14%] Linking C executable asm_offset
[ 14%] Built target asm_offset
Scanning dependencies of target loader_asm_gen_files
[ 21%] Generating gen_defines.asm
[ 21%] Built target loader_asm_gen_files
Scanning dependencies of target vulkan
[ 42%] Building C object loader/CMakeFiles/vulkan.dir/extension_manual.c.o
[ 50%] Building C object loader/CMakeFiles/vulkan.dir/debug_utils.c.o
[ 50%] Building C object loader/CMakeFiles/vulkan.dir/wsi.c.o
[ 50%] Building C object loader/CMakeFiles/vulkan.dir/cJSON.c.o
[ 64%] Building C object loader/CMakeFiles/vulkan.dir/loader.c.o
[ 64%] Building C object loader/CMakeFiles/vulkan.dir/murmurhash.c.o
[ 78%] Building C object loader/CMakeFiles/vulkan.dir/trampoline.c.o
[ 78%] Building C object loader/CMakeFiles/vulkan.dir/dev_ext_trampoline.c.o
[ 85%] Building ASM object loader/CMakeFiles/vulkan.dir/unknown_ext_chain_gas.S.o
[ 92%] Building C object loader/CMakeFiles/vulkan.dir/phys_dev_ext.c.o
/build/source/loader/loader.c: In function 'loader_get_json':
/build/source/loader/loader.c:2659:9: warning: ignoring return value of 'fread' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
 2659 |         fread(buffer, 1, sizeof(buffer), file);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[100%] Linking C shared library libvulkan.so
[100%] Built target vulkan
installing
install flags: SHELL=/nix/store/cwnwyy82wrq53820z6yg7869z8dl5s7g-bash-4.4-p23/bin/bash install
[ 14%] Built target asm_offset
[ 21%] Built target loader_asm_gen_files
[100%] Built target vulkan
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib/pkgconfig/vulkan.pc
-- Installing: /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib/libvulkan.so.1.2.162
-- Installing: /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib/libvulkan.so.1
-- Installing: /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib/libvulkan.so
post-installation fixup
Moving /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib/pkgconfig to /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev/lib/pkgconfig
rmdir: failed to remove '/nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib': Directory not empty
Patching '/nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev/lib/pkgconfig/vulkan.pc' includedir to output /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0
shrinking /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib/libvulkan.so.1.2.162
strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib
patching script interpreter paths in /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0
checking for references to /build/ in /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev
strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev/lib
patching script interpreter paths in /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev
checking for references to /build/ in /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev...
running install tests
vulkan-headers include directory not found in pkg-config file
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix-build
builder for '/nix/store/gxgpbskj0c8sj162bv6kwxy90rpna4jk-vulkan-loader-1.2.162.0.drv' failed with exit code 1; last 10 log lines:
  stripping (with command strip and flags -S) in /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0/lib
  patching script interpreter paths in /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0
  checking for references to /build/ in /nix/store/2qcldap66ypn8bj8ww4p5lx5mk3fvhk6-vulkan-loader-1.2.162.0...
  shrinking RPATHs of ELF executables and libraries in /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev
  strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
  stripping (with command strip and flags -S) in /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev/lib
  patching script interpreter paths in /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev
  checking for references to /build/ in /nix/store/30cv2gcv835gr71d06pl56icwv5daadv-vulkan-loader-1.2.162.0-dev...
  running install tests
  vulkan-headers include directory not found in pkg-config file
```
