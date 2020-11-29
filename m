From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnova: 0.12.3 -> 0.16
Date: Sun, 29 Nov 2020 07:07:46 +0000
Message-ID: <105317.c735353710@nixpkgs.nixlore.dev>
In-Reply-To: <105317@nixpkgs.nixlore.dev>
References: <105317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105317#issuecomment-735353710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105317` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xygrib

  1 package built:

- libnova

xygrib, already fails on master:
```
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/share/doc/XyGrib -DCMAKE_INSTALL_INFODIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin/strip -DCMAKE_RANLIB=/nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin/ranlib -DCMAKE_AR=/nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/rmfv2gl1cyw33aj79fn0913xxcrmkl8v-xygrib-1.2.6.1 -DOPENJPEG_INCLUDE_DIR=/nix/store/4brnnpm8a29mcs8prvw0b2q85ibh0pwf-openjpeg-2.3.1-dev/include/openjpeg-2.3

-- The C compiler identification is Clang 7.1.0
-- The CXX compiler identification is Clang 7.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/b2qvdc4738nl7d8bn6d5gb6p9s34c78v-clang-wrapper-7.1.0/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/b2qvdc4738nl7d8bn6d5gb6p9s34c78v-clang-wrapper-7.1.0/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:56 (find_library):
  Could not find LIBNOVA_LIBRARY using the following names: libnova.a,
  libnova.so


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-xygrib-1.2.6.1.drv-0/source/build/CMakeFiles/CMakeOutput.log".
```
Edit: Fixed in #105338
