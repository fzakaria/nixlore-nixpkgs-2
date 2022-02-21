From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio: init at 3.5.1
Date: Mon, 21 Feb 2022 16:30:39 +0000
Message-ID: <161222.c1047053851@nixpkgs.nixlore.dev>
In-Reply-To: <161222@nixpkgs.nixlore.dev>
References: <161222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161222#issuecomment-1047053851
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build for me:
```
building '/nix/store/3mf5k2n0pbxndch6sf4fzd8m021qkazw-FEBio-3.5.1.drv'...
unpacking sources
unpacking source archive /nix/store/3yy462dph9lzx775537w167qg8vqndli-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/share/doc/FEBio -DCMAKE_INSTALL_INFODIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/sga0l55gm9nlwglk79lmihwb2bpv597j-binutils-2.35.2/bin/ranlib -DCMAKE_AR=/nix/store/sga0l55gm9nlwglk79lmihwb2bpv597j-binutils-2.35.2/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/agxrfi1mng0z2wnq2x13j80aycqs2ib3-FEBio-3.5.1 -DUSE_MKL=On
-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found ZLIB: /nix/store/bqjh8dc6m5plswxrmmn9x4cpxrrw94lv-zlib-1.2.11/lib/libz.so (found version "1.2.11")
CMake Error at CMakeLists.txt:62 (message):
  Could not find libmkl_intel_lp64.so, or libmkl_intel_lp64.a.  Check
  MKL_LIB_DIR
Call Stack (most recent call first):
  CMakeLists.txt:71 (findLib)


CMake Error at CMakeLists.txt:62 (message):
  Could not find libmkl_core.so, or libmkl_core.a.  Check MKL_LIB_DIR
Call Stack (most recent call first):
  CMakeLists.txt:71 (findLib)


CMake Error at CMakeLists.txt:62 (message):
  Could not find libmkl_intel_thread.so, or libmkl_intel_thread.a.  Check
  MKL_LIB_DIR
Call Stack (most recent call first):
  CMakeLists.txt:71 (findLib)


CMake Error at CMakeLists.txt:77 (message):
  Could not find MKL OMP library.  Check MKL_OMP_LIB.


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/3mf5k2n0pbxndch6sf4fzd8m021qkazw-FEBio-3.5.1.drv' failed with exit code 1
error: build of '/nix/store/3mf5k2n0pbxndch6sf4fzd8m021qkazw-FEBio-3.5.1.drv' failed
