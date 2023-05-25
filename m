From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Thu, 25 May 2023 23:55:11 +0000
Message-ID: <234097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

> **Note**
> Converted to a draft while I finish up and simplify.

- Marks packages in `cudaPackages` as broken if the requested compute capabilities (either from `config` or from `defaultCapabilities`) are not provided by the requested version.
- Adds `cudaSupportedCapabilities` as an attribute to `cudaFlags`, providing visibility into the versions supported by a particular CUDA release.
- Refactors `common.nix` used to build `cudaPackages.cudatoolkit` to avoid using `rec` and explicitly imports commonly used functions.

There is duplication which I'm not entirely happy with, but in my opinion it's better than what we have currently.

Previously, with the following `config.nix`,
```nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
  cudaForwardCompat = false;
}
```
such errors would be discovered by NVCC failing to build a binary for the unsupported capability. Here's an attempt to build `magma`:
```console
$ nix build --impure -L .#magma
magma> unpacking sources
magma> unpacking source archive /nix/store/vmjzj2qmqsrn4s8davbd3p9plf777ihf-magma-2.7.1.tar.gz
magma> source root is magma-2.7.1
magma> setting SOURCE_DATE_EPOCH to timestamp 1677097364 of file magma-2.7.1/Makefile
magma> patching sources
magma> configuring
magma> fixing cmake files...
magma> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/share/doc/MAGMA -DCMAKE_INSTALL_INFODIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/jd2jamjrg7mwp19591r90m1wh5if3nay-gfortran-wrapper-12.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/jd2jamjrg7mwp19591r90m1wh5if3nay-gfortran-wrapper-12.2.0/bin/ranlib -DCMAKE_AR=/nix/store/jd2jamjrg7mwp19591r90m1wh5if3nay-gfortran-wrapper-12.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1 -DGPU_TARGET= -DCMAKE_CUDA_ARCHITECTURES=89 -DMIN_ARCH=890 -DCMAKE_C_COMPILER=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin/cc -DCMAKE_CXX_COMPILER=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin/c++ -DMAGMA_ENABLE_CUDA=ON -DCUDA_HOST_COMPILER=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin -DCMAKE_CUDA_HOST_COMPILER=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin
magma> -- The C compiler identification is GNU 11.3.0
magma> -- The CXX compiler identification is GNU 11.3.0
magma> -- The Fortran compiler identification is GNU 12.2.0
magma> -- Detecting C compiler ABI info
magma> -- Detecting C compiler ABI info - done
magma> -- Check for working C compiler: /nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin/cc - skipped
magma> -- Detecting C compile features
magma> -- Detecting C compile features - done
magma> -- Detecting CXX compiler ABI info
magma> -- Detecting CXX compiler ABI info - done
magma> -- Check for working CXX compiler: /nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin/c++ - skipped
magma> -- Detecting CXX compile features
magma> -- Detecting CXX compile features - done
magma> -- Detecting Fortran compiler ABI info
magma> -- Detecting Fortran compiler ABI info - done
magma> -- Check for working Fortran compiler: /nix/store/jd2jamjrg7mwp19591r90m1wh5if3nay-gfortran-wrapper-12.2.0/bin/gfortran - skipped
magma> -- Performing Test COMPILER_SUPPORTS_CXX11
magma> -- Performing Test COMPILER_SUPPORTS_CXX11 - Success
magma> -- Performing Test COMPILER_SUPPORTS_CXX0X
magma> -- Performing Test COMPILER_SUPPORTS_CXX0X - Success
magma> -- Performing Test COMPILER_SUPPORTS_FPIC
magma> -- Performing Test COMPILER_SUPPORTS_FPIC - Success
magma> -- Performing Test COMPILER_SUPPORTS_C99
magma> -- Performing Test COMPILER_SUPPORTS_C99 - Success
magma> -- Detecting Fortran/C Interface
magma> -- Detecting Fortran/C Interface - Found GLOBAL and MODULE mangling
magma> -- Found OpenMP_C: -fopenmp (found version "4.5")
magma> -- Found OpenMP_CXX: -fopenmp (found version "4.5")
magma> -- Found OpenMP_Fortran: -fopenmp (found version "4.5")
magma> -- Found OpenMP: TRUE (found version "4.5")
magma> -- Found OpenMP
magma> --     OpenMP_C_FLAGS   -fopenmp
magma> --     OpenMP_CXX_FLAGS -fopenmp
magma> -- The CUDA compiler identification is NVIDIA 11.7.64
magma> -- Detecting CUDA compiler ABI info
magma> -- Detecting CUDA compiler ABI info - failed
magma> -- Check for working CUDA compiler: /nix/store/9vnwi402zlcd47n5hffkxz3hhr31z5hb-cuda-native-redist-11.7/bin/nvcc
magma> -- Check for working CUDA compiler: /nix/store/9vnwi402zlcd47n5hffkxz3hhr31z5hb-cuda-native-redist-11.7/bin/nvcc - broken
magma> CMake Error at /nix/store/fic9avx8yabwb3ib8m49ld3kq9fkwwwd-cmake-3.25.3/share/cmake-3.25/Modules/CMakeTestCUDACompiler.cmake:103 (message):
magma>   The CUDA compiler
magma>     "/nix/store/9vnwi402zlcd47n5hffkxz3hhr31z5hb-cuda-native-redist-11.7/bin/nvcc"
magma>   is not able to compile a simple test program.
magma>   It fails with the following output:
magma>     Change Dir: /build/magma-2.7.1/build/CMakeFiles/CMakeScratch/TryCompile-BemqXw
magma>     Run Build Command(s):/nix/store/rcakkm09fivblba082qb6jch02926qhq-ninja-1.11.1/bin/ninja cmTC_b80b7 && [1/2] Building CUDA object CMakeFiles/cmTC_b80b7.dir/main.cu.o
magma>     FAILED: CMakeFiles/cmTC_b80b7.dir/main.cu.o
magma>     /nix/store/9vnwi402zlcd47n5hffkxz3hhr31z5hb-cuda-native-redist-11.7/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin   -O3 -DNDEBUG --generate-code=arch=compute_89,code=[compute_89,sm_89] -MD -MT CMakeFiles/cmTC_b80b7.dir/main.cu.o -MF CMakeFiles/cmTC_b80b7.dir/main.cu.o.d -x cu -c /build/magma-2.7.1/build/CMakeFiles/CMakeScratch/TryCompile-BemqXw/main.cu -o CMakeFiles/cmTC_b80b7.dir/main.cu.o
magma>     nvcc fatal   : Unsupported gpu architecture 'compute_89'
magma>     ninja: build stopped: subcommand failed.
magma>   CMake will not be able to correctly generate this project.
magma> Call Stack (most recent call first):
magma>   CMakeLists.txt:116 (enable_language)
magma> 
magma> -- Configuring incomplete, errors occurred!
magma> See also "/build/magma-2.7.1/build/CMakeFiles/CMakeOutput.log".
magma> See also "/build/magma-2.7.1/build/CMakeFiles/CMakeError.log".
error: builder for '/nix/store/pbhrw4cv5h5f85nvgam0l5l3kdlrly2s-magma-2.7.1.drv' failed with exit code 1
```
With this change, we now receive an error when attempting to build Magma with the default version of CUDA:
```console
$ nix build --impure -L .#magma
warning: Git tree '/home/connorbaker/Documents/nixpkgs' is dirty
trace: warning: CUDA 11.7 supports the following capabilities:
  3.5, 3.7, 5.0, 5.2, 5.3, 6.0, 6.1, 6.2, 7.0, 7.2, 7.5, 8.0, 8.6, 8.7
However, the following unsupported capabilities were requested:
  8.9
This means that packages relying on this version of CUDA are not available.
If possible, consider upgrading to a newer version of CUDA.

error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'magma-2.7.1'
         whose name attribute is located at /nix/store/2hzmcyn14sdak3pkmzpdx455z5y53ia8-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'buildInputs' of derivation 'magma-2.7.1'

         at /nix/store/2hzmcyn14sdak3pkmzpdx455z5y53ia8-source/pkgs/stdenv/generic/make-derivation.nix:350:7:

          349|       depsHostHost                = lib.elemAt (lib.elemAt dependencies 1) 0;
          350|       buildInputs                 = lib.elemAt (lib.elemAt dependencies 1) 1;
             |       ^
          351|       depsTargetTarget            = lib.elemAt (lib.elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘libcublas-11.10.1.25’ in /nix/store/2hzmcyn14sdak3pkmzpdx455z5y53ia8-source/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix:83 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
If we were in doubt, we can evaluate `cudaFlags.cudaSupportedCapabilities` with the default version of CUDA to confirm that it does not support 8.9:
```console
$ nix eval --impure .#cudaPackages.cudaFlags.cudaSupportedCapabilities
[ "3.5" "3.7" "5.0" "5.2" "5.3" "6.0" "6.1" "6.2" "7.0" "7.2" "7.5" "8.0" "8.6" "8.7" ]
```
Compare this with the error we would receive trying to build `magma` without this change:
```console
$ nix build --impure -L .#magma
magma> unpacking sources
magma> unpacking source archive /nix/store/vmjzj2qmqsrn4s8davbd3p9plf777ihf-magma-2.7.1.tar.gz
magma> source root is magma-2.7.1
magma> setting SOURCE_DATE_EPOCH to timestamp 1677097364 of file magma-2.7.1/Makefile
magma> patching sources
magma> configuring
magma> fixing cmake files...
magma> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/share/doc/MAGMA -DCMAKE_INSTALL_INFODIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/jd2jamjrg7mwp19591r90m1wh5if3nay-gfortran-wrapper-12.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/jd2jamjrg7mwp19591r90m1wh5if3nay-gfortran-wrapper-12.2.0/bin/ranlib -DCMAKE_AR=/nix/store/jd2jamjrg7mwp19591r90m1wh5if3nay-gfortran-wrapper-12.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ys9k6xrksjx5abn7qqkl34czxhqxldjp-magma-2.7.1 -DGPU_TARGET= -DCMAKE_CUDA_ARCHITECTURES=89 -DMIN_ARCH=890 -DCMAKE_C_COMPILER=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin/cc -DCMAKE_CXX_COMPILER=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin/c++ -DMAGMA_ENABLE_CUDA=ON -DCUDA_HOST_COMPILER=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin -DCMAKE_CUDA_HOST_COMPILER=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin
magma> -- The C compiler identification is GNU 11.3.0
magma> -- The CXX compiler identification is GNU 11.3.0
magma> -- The Fortran compiler identification is GNU 12.2.0
magma> -- Detecting C compiler ABI info
magma> -- Detecting C compiler ABI info - done
magma> -- Check for working C compiler: /nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin/cc - skipped
magma> -- Detecting C compile features
magma> -- Detecting C compile features - done
magma> -- Detecting CXX compiler ABI info
magma> -- Detecting CXX compiler ABI info - done
magma> -- Check for working CXX compiler: /nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin/c++ - skipped
magma> -- Detecting CXX compile features
magma> -- Detecting CXX compile features - done
magma> -- Detecting Fortran compiler ABI info
magma> -- Detecting Fortran compiler ABI info - done
magma> -- Check for working Fortran compiler: /nix/store/jd2jamjrg7mwp19591r90m1wh5if3nay-gfortran-wrapper-12.2.0/bin/gfortran - skipped
magma> -- Performing Test COMPILER_SUPPORTS_CXX11
magma> -- Performing Test COMPILER_SUPPORTS_CXX11 - Success
magma> -- Performing Test COMPILER_SUPPORTS_CXX0X
magma> -- Performing Test COMPILER_SUPPORTS_CXX0X - Success
magma> -- Performing Test COMPILER_SUPPORTS_FPIC
magma> -- Performing Test COMPILER_SUPPORTS_FPIC - Success
magma> -- Performing Test COMPILER_SUPPORTS_C99
magma> -- Performing Test COMPILER_SUPPORTS_C99 - Success
magma> -- Detecting Fortran/C Interface
magma> -- Detecting Fortran/C Interface - Found GLOBAL and MODULE mangling
magma> -- Found OpenMP_C: -fopenmp (found version "4.5")
magma> -- Found OpenMP_CXX: -fopenmp (found version "4.5")
magma> -- Found OpenMP_Fortran: -fopenmp (found version "4.5")
magma> -- Found OpenMP: TRUE (found version "4.5")
magma> -- Found OpenMP
magma> --     OpenMP_C_FLAGS   -fopenmp
magma> --     OpenMP_CXX_FLAGS -fopenmp
magma> -- The CUDA compiler identification is NVIDIA 11.7.64
magma> -- Detecting CUDA compiler ABI info
magma> -- Detecting CUDA compiler ABI info - failed
magma> -- Check for working CUDA compiler: /nix/store/9vnwi402zlcd47n5hffkxz3hhr31z5hb-cuda-native-redist-11.7/bin/nvcc
magma> -- Check for working CUDA compiler: /nix/store/9vnwi402zlcd47n5hffkxz3hhr31z5hb-cuda-native-redist-11.7/bin/nvcc - broken
magma> CMake Error at /nix/store/fic9avx8yabwb3ib8m49ld3kq9fkwwwd-cmake-3.25.3/share/cmake-3.25/Modules/CMakeTestCUDACompiler.cmake:103 (message):
magma>   The CUDA compiler
magma>     "/nix/store/9vnwi402zlcd47n5hffkxz3hhr31z5hb-cuda-native-redist-11.7/bin/nvcc"
magma>   is not able to compile a simple test program.
magma>   It fails with the following output:
magma>     Change Dir: /build/magma-2.7.1/build/CMakeFiles/CMakeScratch/TryCompile-BemqXw
magma>     Run Build Command(s):/nix/store/rcakkm09fivblba082qb6jch02926qhq-ninja-1.11.1/bin/ninja cmTC_b80b7 && [1/2] Building CUDA object CMakeFiles/cmTC_b80b7.dir/main.cu.o
magma>     FAILED: CMakeFiles/cmTC_b80b7.dir/main.cu.o
magma>     /nix/store/9vnwi402zlcd47n5hffkxz3hhr31z5hb-cuda-native-redist-11.7/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/rai3zb3njw7n2riba6c8h66rgy6k1rzc-gcc-wrapper-11.3.0/bin   -O3 -DNDEBUG --generate-code=arch=compute_89,code=[compute_89,sm_89] -MD -MT CMakeFiles/cmTC_b80b7.dir/main.cu.o -MF CMakeFiles/cmTC_b80b7.dir/main.cu.o.d -x cu -c /build/magma-2.7.1/build/CMakeFiles/CMakeScratch/TryCompile-BemqXw/main.cu -o CMakeFiles/cmTC_b80b7.dir/main.cu.o
magma>     nvcc fatal   : Unsupported gpu architecture 'compute_89'
magma>     ninja: build stopped: subcommand failed.
magma>   CMake will not be able to correctly generate this project.
magma> Call Stack (most recent call first):
magma>   CMakeLists.txt:116 (enable_language)
magma> 
magma> -- Configuring incomplete, errors occurred!
magma> See also "/build/magma-2.7.1/build/CMakeFiles/CMakeOutput.log".
magma> See also "/build/magma-2.7.1/build/CMakeFiles/CMakeError.log".
error: builder for '/nix/store/pbhrw4cv5h5f85nvgam0l5l3kdlrly2s-magma-2.7.1.drv' failed with exit code 1
````

Another example, this time attempting to build `python3Packages.torch`, which relies on `cudaPackages.cudaToolkit`:
```console
$ nix build --impure -L .#python3Packages.torch
warning: Git tree '/home/connorbaker/Documents/nixpkgs' is dirty
trace: warning: CUDA 11.7.0 supports the following capabilities:
  3.5, 3.7, 5.0, 5.2, 5.3, 6.0, 6.1, 6.2, 7.0, 7.2, 7.5, 8.0, 8.6, 8.7
However, the following unsupported capabilities were requested:
  8.9
This means that packages relying on this version of CUDA are not available.
If possible, consider upgrading to a newer version of CUDA.

error:
       … while evaluating a branch condition

         at /nix/store/2hzmcyn14sdak3pkmzpdx455z5y53ia8-source/pkgs/development/interpreters/python/default.nix:41:13:

           40|           func = name: value:
           41|             if lib.isDerivation value then
             |             ^
           42|               lib.extendDerivation (valid value || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.") {} value

       … while evaluating a branch condition

         at /nix/store/2hzmcyn14sdak3pkmzpdx455z5y53ia8-source/lib/customisation.nix:92:7:

           91|     in
           92|       if builtins.isAttrs result then
             |       ^
           93|         result // {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘cudatoolkit-11.7.0’ in /nix/store/2hzmcyn14sdak3pkmzpdx455z5y53ia8-source/pkgs/development/compilers/cudatoolkit/common.nix:371 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234097
base-commit: 592d4ee6e7220fe480f490631b900b7bd50d3860
