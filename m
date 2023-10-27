From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Fri, 27 Oct 2023 02:26:34 +0000
Message-ID: <256324.c1782188665@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1782188665
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`magma` is failing for me on an NVIDIA Jetson Orin NX with `cudaCapabilities = [ "8.7" ]`.

Log
```
Sourcing setup-cuda-hook
Executing setupCUDAToolkitCompilers
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/icmm2apcmxxl4zvx5k75ya8aj3n72ifm-magma-2.7.2.tar.gz
source root is magma-2.7.2
setting SOURCE_DATE_EPOCH to timestamp 1692969612 of file magma-2.7.2/docs/html/resize.js
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/share/doc/MAGMA -DCMAKE_INSTALL_INFODIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/5pddfdaafk05w3j1cj38n9mzwrhwkqmv-gfortran-wrapper-12.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/5pddfdaafk05w3j1cj38n9mzwrhwkqmv-gfortran-wrapper-12.3.0/bin/ranlib -DCMAKE_AR=/nix/store/5pddfdaafk05w3j1cj38n9mzwrhwkqmv-gfortran-wrapper-12.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/bcikic9m1j14f5bfar1619pfr1lds0ra-magma-2.7.2 -DGPU_TARGET= -DBUILD_SHARED_LIBS=OFF -DCMAKE_CUDA_ARCHITECTURES=87 -DMIN_ARCH=870 -DCMAKE_C_COMPILER=/nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin/cc -DCMAKE_CXX_COMPILER=/nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin/c++ -DMAGMA_ENABLE_CUDA=ON -DCUDA_HOST_COMPILER=/nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin/c++ -DCMAKE_CUDA_HOST_COMPILER=/nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin/c++ -DCUDAToolkit_INCLUDE_DIR=/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/include;/nix/store/znm3agz59xw67g1l7akk4ax507cgkhp4-cuda_cudart-12.0.146-dev/include;/nix/store/nrx761qlkd3r75jcyy4kpz9sllk3xk4f-libcublas-12.0.2.224-dev/include;/nix/store/vd3phar5a3fsfj2da6290hic8snb6lwd-libcusparse-12.0.1.140-dev/include;/nix/store/fcxfbfn9j6x6slmsvyrh9nyjciimrr35-cuda_profiler_api-12.0.140-dev/include;/nix/store/7k5xck947vy2cijhlxgm53k0q8g8cyb4-cuda_cccl-12.0.140-dev/include -DCUDAToolkit_ROOT=/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140;/nix/store/znm3agz59xw67g1l7akk4ax507cgkhp4-cuda_cudart-12.0.146-dev;/nix/store/ybrd8p0nqk9pzhcjcv6wf2rsqvwkjd21-cuda_cudart-12.0.146-lib;/nix/store/yadj3cw0vk3ma9wsi98knpfb4hi94hkd-cuda_cudart-12.0.146-static;/nix/store/nrx761qlkd3r75jcyy4kpz9sllk3xk4f-libcublas-12.0.2.224-dev;/nix/store/a5gy606dvcp2ba43i1hl9mpxa4bqkc64-libcublas-12.0.2.224-lib;/nix/store/vd3phar5a3fsfj2da6290hic8snb6lwd-libcusparse-12.0.1.140-dev;/nix/store/rb3ibiaxk9iz50j9fqx58vd9lf3sxx0m-libcusparse-12.0.1.140-lib;/nix/store/fcxfbfn9j6x6slmsvyrh9nyjciimrr35-cuda_profiler_api-12.0.140-dev;/nix/store/7k5xck947vy2cijhlxgm53k0q8g8cyb4-cuda_cccl-12.0.140-dev 
-- The C compiler identification is GNU 12.3.0
-- The CXX compiler identification is GNU 12.3.0
-- The Fortran compiler identification is GNU 12.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin/cc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin/c++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting Fortran compiler ABI info
-- Detecting Fortran compiler ABI info - done
-- Check for working Fortran compiler: /nix/store/5pddfdaafk05w3j1cj38n9mzwrhwkqmv-gfortran-wrapper-12.3.0/bin/gfortran - skipped
-- Performing Test COMPILER_SUPPORTS_CXX11
-- Performing Test COMPILER_SUPPORTS_CXX11 - Success
-- Performing Test COMPILER_SUPPORTS_CXX0X
-- Performing Test COMPILER_SUPPORTS_CXX0X - Success
-- Performing Test COMPILER_SUPPORTS_FPIC
-- Performing Test COMPILER_SUPPORTS_FPIC - Success
-- Performing Test COMPILER_SUPPORTS_C99
-- Performing Test COMPILER_SUPPORTS_C99 - Success
-- Detecting Fortran/C Interface
-- Detecting Fortran/C Interface - Found GLOBAL and MODULE mangling
-- Found OpenMP_C: -fopenmp (found version "4.5") 
-- Found OpenMP_CXX: -fopenmp (found version "4.5") 
-- Found OpenMP_Fortran: -fopenmp (found version "4.5") 
-- Found OpenMP: TRUE (found version "4.5")  
-- Found OpenMP
--     OpenMP_C_FLAGS   -fopenmp
--     OpenMP_CXX_FLAGS -fopenmp
[31mCMake Error at /nix/store/gvq8kmlamwjggjapbyw37i4cspajsplc-cmake-3.26.4/share/cmake-3.26/Modules/CMakeDetermineCompilerId.cmake:751 (message):
  Compiling the CUDA compiler identification source file
  "CMakeCUDACompilerId.cu" failed.

  Compiler:
  /nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/nvcc

  Build flags:

  Id flags:
  --keep;--keep-dir;tmp;-ccbin=/nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin/c++
  -v



  The output was:

  2

  nvcc warning : incompatible redefinition for option 'compiler-bindir', the
  last value of this option was used

  #$ NVCC_PREPEND_FLAGS="
  --compiler-bindir=/nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin
  -Xfatbin=-compress-all"

  #$ NVCC_APPEND_FLAGS=" -L@cudartLib@/lib -L@cudartStatic@/lib
  -I@cudartInclude@/include"

  #$ _NVVM_BRANCH_=nvvm

  #$ _SPACE_=

  #$ _CUDART_=cudart

  #$
  _HERE_=/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin

  #$
  _THERE_=/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin

  #$ _TARGET_SIZE_=

  #$ _TARGET_DIR_=

  #$ _TARGET_SIZE_=64

  #$
  TOP=/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/..

  #$
  NVVMIR_LIBRARY_DIR=/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/../nvvm/libdevice


  #$
  LD_LIBRARY_PATH=/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/../lib:


  #$
  PATH=/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/../nvvm/bin:/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin:/nix/store/gvq8kmlamwjggjapbyw37i4cspajsplc-cmake-3.26.4/bin:/nix/store/18966ppvmcylv6gykdddzyrgvk6a56va-ninja-1.11.1/bin:/nix/store/5pddfdaafk05w3j1cj38n9mzwrhwkqmv-gfortran-wrapper-12.3.0/bin:/nix/store/73y97sr42lkg2fyzmqyw11np08cqg6vm-binutils-wrapper-2.40/bin:/nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin:/nix/store/pdqldhcsam8caqmfx9h7ag81wk7zj8cg-glibc-2.38-23-bin/bin:/nix/store/yzjayfz7wj5qjr7gc7lxxlyknrjv629d-coreutils-9.3/bin:/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin:/nix/store/h0m1lbs2kwj1nzgbnrcnl9lh0ibpc3n3-patchelf-0.15.0/bin:/nix/store/pnq8ll8ayvlkw6p0xh9fmqn94v4lfi78-gcc-wrapper-12.3.0/bin:/nix/store/p6c9dnykv4a5fir64xn28z5qrh9y519q-gcc-12.3.0/bin:/nix/store/i9d9pcz0vb21g8l42bal5x44snmzhyhd-binutils-wrapper-2.40/bin:/nix/store/yzjayfz7wj5qjr7gc7lxxlyknrjv629d-coreutils-9.3/bin:/nix/store/30v4rl287cjngxf74wsk4bfr6f4b4m4n-findutils-4.9.0/bin:/nix/store/8hpla0x98q0rljbssyn2k9mp7kw106fz-diffutils-3.10/bin:/nix/store/3vk6zr0a9wxnyy5kxzdli8amlq3jyx2i-gnused-4.9/bin:/nix/store/56ywcai3wk520ib1jxac6wpwvi61wm45-gnugrep-3.11/bin:/nix/store/j0wajgmfxbszcs7q642k3csy023cmmac-gawk-5.2.2/bin:/nix/store/hlzkhprf0qrqqdn1s801j2h3rlfd4fpa-gnutar-1.35/bin:/nix/store/bnvgr7vpmgarna14i067m4a3w6biihqx-gzip-1.13/bin:/nix/store/858bz1aiz6v93xb3m7jyjfk42acwzxiv-bzip2-1.0.8-bin/bin:/nix/store/1fclfqxwlrnwxw57icqwnmzzk7lqfjwy-gnumake-4.4.1/bin:/nix/store/5manmilmar3d8209ggbshm1hpg5ps9px-bash-5.2-p15/bin:/nix/store/klws8w4ck6278w2nhcf1j28zf6601q5w-patch-2.7.6/bin:/nix/store/f6hbrgr4i30lf67ymlr8qhkq7y2hdbkg-xz-5.4.4-bin/bin:/nix/store/pmsc4193a7ldzwbb8clfvbgk2kz71ibi-file-5.45/bin


  #$
  INCLUDES="-I/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/..//include"


  #$ LIBRARIES=
  "-L/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/..//lib64/stubs"
  "-L/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/..//lib64"


  #$ CUDAFE_FLAGS=

  #$ PTXAS_FLAGS=

  #$ rm tmp/a_dlink.reg.c

  #$ "/nix/store/pc19mc9kflkc2cls27i7wnbvrlpp8l4z-gcc-wrapper-12.3.0/bin"/c++
  -D__CUDA_ARCH_LIST__=520 -E -x c++ -D__CUDACC__ -D__NVCC__
  -I"@cudartInclude@/include"
  "-I/nix/store/v3y1rx3y0bni5xc431abzq22c80g7rbi-cuda_nvcc-12.0.140/bin/..//include"
  -D__CUDACC_VER_MAJOR__=12 -D__CUDACC_VER_MINOR__=0
  -D__CUDACC_VER_BUILD__=140 -D__CUDA_API_VER_MAJOR__=12
  -D__CUDA_API_VER_MINOR__=0 -D__NVCC_DIAG_PRAGMA_SUPPORT__=1 -include
  "cuda_runtime.h" "CMakeCUDACompilerId.cu" -o
  "tmp/CMakeCUDACompilerId.cpp4.ii"

  #$ cudafe++ --c++17 --gnu_version=120300 --display_error_number
  --orig_src_file_name "CMakeCUDACompilerId.cu" --orig_src_path_name
  "/build/magma-2.7.2/build/CMakeFiles/3.26.4/CompilerIdCUDA/CMakeCUDACompilerId.cu"
  --allow_managed --unsigned_chars --unsigned_wchar_t --m64 --parse_templates
  --gen_c_file_name "tmp/CMakeCUDACompilerId.cudafe1.cpp" --stub_file_name
  "CMakeCUDACompilerId.cudafe1.stub.c" --gen_module_id_file
  --module_id_file_name "tmp/CMakeCUDACompilerId.module_id"
  "tmp/CMakeCUDACompilerId.cpp4.ii"


  /nix/store/ykbz3nwq9gzgmimr133fjj2zxri92i8f-glibc-2.38-23-dev/include/bits/math-vector.h(30):
  error: identifier "__Float32x4_t" is undefined




  /nix/store/ykbz3nwq9gzgmimr133fjj2zxri92i8f-glibc-2.38-23-dev/include/bits/math-vector.h(31):
  error: identifier "__Float64x2_t" is undefined




  /nix/store/ykbz3nwq9gzgmimr133fjj2zxri92i8f-glibc-2.38-23-dev/include/bits/math-vector.h(40):
  error: identifier "__SVFloat32_t" is undefined




  /nix/store/ykbz3nwq9gzgmimr133fjj2zxri92i8f-glibc-2.38-23-dev/include/bits/math-vector.h(41):
  error: identifier "__SVFloat64_t" is undefined




  /nix/store/ykbz3nwq9gzgmimr133fjj2zxri92i8f-glibc-2.38-23-dev/include/bits/math-vector.h(42):
  error: identifier "__SVBool_t" is undefined



  5 errors detected in the compilation of "CMakeCUDACompilerId.cu".

  # --error 0x2 --





Call Stack (most recent call first):
  /nix/store/gvq8kmlamwjggjapbyw37i4cspajsplc-cmake-3.26.4/share/cmake-3.26/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
  /nix/store/gvq8kmlamwjggjapbyw37i4cspajsplc-cmake-3.26.4/share/cmake-3.26/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
  /nix/store/gvq8kmlamwjggjapbyw37i4cspajsplc-cmake-3.26.4/share/cmake-3.26/Modules/CMakeDetermineCUDACompiler.cmake:307 (CMAKE_DETERMINE_COMPILER_ID)
  CMakeLists.txt:116 (enable_language)

[0m
-- Configuring incomplete, errors occurred!
```
