From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musikcube is failing to build on missing libsystemd
Date: Fri, 13 May 2022 07:56:27 +0000
Message-ID: <172818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172818
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *musikcube*

### Build log
```
solene@t470 ~/d/nixpkgs (master)> nix-build -A musikcube
this derivation will be built:
  /nix/store/jp25i56cawi600ii491040k9va2vhslx-musikcube-0.97.0.drv
building '/nix/store/jp25i56cawi600ii491040k9va2vhslx-musikcube-0.97.0.drv'...
unpacking sources
unpacking source archive /nix/store/gfcn973zr3q58y12jjzvz4slh6s8w6lw-source
source root is source
patching sources
applying patch /nix/store/m9jligpqx6wzpg9mlaasgx29hfxmddwm-ncurses-6.3.patch
patching file src/musikcube/app/window/TransportWindow.cpp
patching file src/musikcube/cursespp/DialogOverlay.cpp
patching file src/musikcube/cursespp/InputOverlay.cpp
patching file src/musikcube/cursespp/ListOverlay.cpp
patching file src/musikcube/cursespp/ShortcutsWindow.cpp
patching file src/musikcube/cursespp/ToastOverlay.cpp
applying patch /nix/store/dyyzlwkqy2n1rihiybswlrxhp7iphw66-0001-apple-cmake.patch
patching file src/musikcube/CMakeLists.txt
Hunk #1 succeeded at 97 (offset -1 lines).
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/share/doc/musikcube -DCMAKE_INSTALL_INFODIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/4qzvi4vpjp6c9kb2y21apkpp9n6m28fz-musikcube-0.97.0 -DDISABLE_STRIP=true 
-- The C compiler identification is GNU 11.3.0
-- The CXX compiler identification is GNU 11.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
-- Performing Test LLVM_HAS_ATOMICS
-- Performing Test LLVM_HAS_ATOMICS - Success
-- [standalone-build] *NOT* enabled!
-- [build] ENABLE_BUNDLED_TAGLIB not defined, setting to 'true'
-- [cross-compile] not enabled!
-- [vendor-link-directories] 
-- [vendor-include-directories] 
-- [os-system-libs] /nix/store/ybkkrhdwdj227kr20vk8qnzqnmj7a06x-glibc-2.34-115/lib/libdl.so
-- Found Boost: /nix/store/1w5fsr9m28585fsbbppc8cc69x8cpi4v-boost-1.77.0-dev/lib/cmake/Boost-1.77.0/BoostConfig.cmake (found suitable version "1.77.0", minimum required is "1.55.0") found components: system filesystem thread 
-- [boost] libs: Boost::systemBoost::filesystemBoost::thread
-- [boost] includes: /nix/store/1w5fsr9m28585fsbbppc8cc69x8cpi4v-boost-1.77.0-dev/include
-- [build] musikcube_LINK_LIBS: /nix/store/ybkkrhdwdj227kr20vk8qnzqnmj7a06x-glibc-2.34-115/lib/libdl.soBoost::systemBoost::filesystemBoost::thread/nix/store/dj1c8qlb1jhdwyqvqrmfhp115qi6d30c-curl-7.83.0/lib/libcurl.so/nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libssl.so/nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so/nix/store/99f5nyf2zm2fp6h5gscs6q1slz3wr56r-zlib-1.2.12/lib/libz.so
-- [ncurses] using library names with 'w' prefix
-- [ncurses] not Darwin! will attempt to link against libtinfo
-- [musikcube] using libtinfo at: /nix/store/aypmq3ggc29aacyxvj062jhy3821pph4-ncurses-6.3/lib/libtinfo.so
-- [musikcube] using libncurses at: /nix/store/aypmq3ggc29aacyxvj062jhy3821pph4-ncurses-6.3/lib/libncursesw.so
-- [musikcube] using libpanel at: /nix/store/aypmq3ggc29aacyxvj062jhy3821pph4-ncurses-6.3/lib/libpanelw.so
-- [add-plugin] adding 'taglibreader' at path 'src/plugins/taglib_plugin
-- [taglibmetadatareader] using bundled taglib = true
-- [taglibmetadatareader] CMAKE_TOOLCHAIN_FILE=
-- [taglibmetadatareader] using /build/source/src/plugins/taglib_plugin/taglib-1.11/stage/lib/libtag.a
-- [add-plugin] adding 'nullout' at path 'src/plugins/nullout
-- [add-plugin] adding 'server' at path 'src/plugins/server
-- [server] using /nix/store/02a1x4mipc7yfk7fvmx3myx9c2sh6b5b-libmicrohttpd-0.9.71/lib/libmicrohttpd.so, /nix/store/99f5nyf2zm2fp6h5gscs6q1slz3wr56r-zlib-1.2.12/lib/libz.so
-- [add-plugin] adding 'httpdatastream' at path 'src/plugins/httpdatastream
-- [add-plugin] adding 'stockencoders' at path 'src/plugins/stockencoders
-- [add-plugin] adding 'supereqdsp' at path 'src/plugins/supereqdsp
-- [add-plugin] adding 'gmedecoder' at path 'src/plugins/gmedecoder
-- [add-plugin] adding 'ffmpegdecoder' at path 'src/plugins/ffmpegdecoder
-- [mpris] systemd found at /nix/store/9c90b5pmgj1pbdvgnalhldhfcj98p400-systemd-250.4/lib/libsystemd.so
-- [mpris] setting ENABLE_MPRIS=true
-- [add-plugin] adding 'alsaout' at path 'src/plugins/alsaout
-- [add-plugin] adding 'pulseout' at path 'src/plugins/pulseout
-- [add-plugin] adding 'mpris' at path 'src/plugins/mpris
-- Found PkgConfig: /nix/store/shgkj0lsgs0swgvrzz81dwykz6a519mf-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2") 
-- Checking for module 'libsystemd'
--   No package 'libsystemd' found
CMake Error at /nix/store/6ny30wbk9zbr8snyzlxjchwp9kvgbk9s-cmake-3.22.3/share/cmake-3.22/Modules/FindPkgConfig.cmake:603 (message):
  A required package was not found
Call Stack (most recent call first):
  /nix/store/6ny30wbk9zbr8snyzlxjchwp9kvgbk9s-cmake-3.22.3/share/cmake-3.22/Modules/FindPkgConfig.cmake:825 (_pkg_check_modules_internal)
  src/plugins/mpris/CMakeLists.txt:6 (pkg_check_modules)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
error: builder for '/nix/store/jp25i56cawi600ii491040k9va2vhslx-musikcube-0.97.0.drv' failed with exit code 1;
       last 10 log lines:
       > --   No package 'libsystemd' found
       > CMake Error at /nix/store/6ny30wbk9zbr8snyzlxjchwp9kvgbk9s-cmake-3.22.3/share/cmake-3.22/Modules/FindPkgConfig.cmake:603 (message):
       >   A required package was not found
       > Call Stack (most recent call first):
       >   /nix/store/6ny30wbk9zbr8snyzlxjchwp9kvgbk9s-cmake-3.22.3/share/cmake-3.22/Modules/FindPkgConfig.cmake:825 (_pkg_check_modules_internal)
       >   src/plugins/mpris/CMakeLists.txt:6 (pkg_check_modules)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/jp25i56cawi600ii491040k9va2vhslx-musikcube-0.97.0.drv'.
```


### Notify maintainers

@aanderse 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.36, NixOS, 22.05 (Quokka), 22.05.20220505.c777cdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172818
