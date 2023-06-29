From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] cmake update
Date: Thu, 29 Jun 2023 21:21:40 +0000
Message-ID: <238508.c1613825577@nixpkgs.nixlore.dev>
In-Reply-To: <238508@nixpkgs.nixlore.dev>
References: <238508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238508#issuecomment-1613825577
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke openvino and transitively frigate

```
openvino> configuring
openvino> fixing cmake files...
openvino> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/share/doc/OpenVINO -DCMAKE_INSTALL_INFODIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/fmf140xgbmldfnp6c98fshrr0lx1kadw-binutils-wrapper-2.40/bin/strip -DCMAKE_RANLIB=/nix/store/fmf140xgbmldfnp6c98fshrr0lx1kadw-binutils-wrapper-2.40/bin/ranlib -DCMAKE_AR=/nix/store/fmf140xgbmldfnp6c98fshrr0lx1kadw-binutils-wrapper-2.40/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0 -DCMAKE_PREFIX_PATH:PATH=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0 -DCMAKE_MODULE_PATH:PATH=/nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/lib/cmake -DENABLE_LTO:BOOL=ON -DENABLE_SYSTEM_PROTOBUF:BOOL=OFF -DProtobuf_LIBRARIES=/nix/store/2zchnki5fvsjfc9av32hfkpyk84vw06d-protobuf-3.21.12/lib/libprotobuf.so -DENABLE_SYSTEM_TBB:BOOL=ON -DENABLE_OPENCV:BOOL=ON -DOpenCV_DIR=/nix/store/nf052pha9pfxmkw4dhcg69lf4qc393xr-opencv-4.7.0/lib/cmake/opencv4/ -DENABLE_SYSTEM_PUGIXML:BOOL=ON -DENABLE_ONEDNN_FOR_GPU:BOOL=OFF -DENABLE_INTEL_GNA:BOOL=ON -DENABLE_PYTHON:BOOL=ON -DENABLE_CPPLINT:BOOL=OFF -DBUILD_TESTING:BOOL=OFF -DENABLE_SAMPLES:BOOL=OFF 
openvino> -- The C compiler identification is GNU 12.2.0
openvino> -- The CXX compiler identification is GNU 12.2.0
openvino> -- Detecting C compiler ABI info
openvino> -- Detecting C compiler ABI info - done
openvino> -- Check for working C compiler: /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0/bin/gcc - skipped
openvino> -- Detecting C compile features
openvino> -- Detecting C compile features - done
openvino> -- Detecting CXX compiler ABI info
openvino> -- Detecting CXX compiler ABI info - done
openvino> -- Check for working CXX compiler: /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0/bin/g++ - skipped
openvino> -- Detecting CXX compile features
openvino> -- Detecting CXX compile features - done
openvino> fatal: not a git repository (or any parent up to mount point /)
openvino> Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
openvino> -- OpenVINO version is 2022.3.0 (Build 000)
openvino> fatal: not a git repository (or any parent up to mount point /)
openvino> Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
openvino> fatal: not a git repository (or any parent up to mount point /)
openvino> Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
openvino> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
openvino> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
openvino> -- Found Threads: TRUE  
openvino> -- Performing Test SUGGEST_OVERRIDE_SUPPORTED
openvino> -- Performing Test SUGGEST_OVERRIDE_SUPPORTED - Success
openvino> CMake Warning at cmake/developer_package/clang_format/clang_format.cmake:22 (message):
openvino>   Supported clang-format-9 is not found!
openvino> Call Stack (most recent call first):
openvino>   cmake/developer_package/IEDevScriptsConfig.cmake:312 (include)
openvino>   CMakeLists.txt:26 (find_package)
openvino> 
openvino> 
openvino> CMake Warning at cmake/developer_package/ncc_naming_style/ncc_naming_style.cmake:72 (message):
openvino>   clang-14 libclang-14-dev are not found (required for ncc naming style
openvino>   check)
openvino> Call Stack (most recent call first):
openvino>   cmake/developer_package/IEDevScriptsConfig.cmake:313 (include)
openvino>   CMakeLists.txt:26 (find_package)
openvino> 
openvino> 
openvino> -- OpenVINO Runtime enabled features: 
openvino> -- 
openvino> --     CI_BUILD_NUMBER: 2022.3.0-000--
openvino> --     ENABLE_LTO = ON
openvino> --     OS_FOLDER = OFF
openvino> --     USE_BUILD_TYPE_SUBFOLDER = ON
openvino> --     TREAT_WARNING_AS_ERROR = ON
openvino> --     ENABLE_INTEGRITYCHECK = OFF
openvino> --     ENABLE_SANITIZER = OFF
openvino> --     ENABLE_UB_SANITIZER = OFF
openvino> --     ENABLE_THREAD_SANITIZER = OFF
openvino> --     ENABLE_COVERAGE = OFF
openvino> --     ENABLE_SSE42 = ON
openvino> --     ENABLE_AVX2 = ON
openvino> --     ENABLE_AVX512F = ON
openvino> --     BUILD_SHARED_LIBS = ON
openvino> --     ENABLE_LIBRARY_VERSIONING = ON
openvino> --     ENABLE_FASTER_BUILD = OFF
openvino> --     ENABLE_CPPLINT = OFF
openvino> --     ENABLE_CPPLINT_REPORT = OFF
openvino> --     ENABLE_CLANG_FORMAT = OFF
openvino> --     ENABLE_NCC_STYLE = OFF
openvino> --     VERBOSE_BUILD = OFF
openvino> --     ENABLE_UNSAFE_LOCATIONS = OFF
openvino> --     ENABLE_FUZZING = OFF
openvino> --     ENABLE_INTEL_CPU = ON
openvino> --     ENABLE_TESTS = OFF
openvino> --     ENABLE_COMPILE_TOOL = ON
openvino> --     ENABLE_STRICT_DEPENDENCIES = ON
openvino> --     ENABLE_CLDNN = ON
openvino> --     ENABLE_INTEL_GPU = ON
openvino> --     ENABLE_ONEDNN_FOR_GPU = OFF
openvino> --     ENABLE_PROFILING_ITT = OFF
openvino> --     ENABLE_PROFILING_FILTER = ALL
openvino> --     ENABLE_PROFILING_FIRST_INFERENCE = ON
openvino> --     SELECTIVE_BUILD = OFF
openvino> --     ENABLE_ERROR_HIGHLIGHT = ON
openvino> --     ENABLE_DOCS = OFF
openvino> --     ENABLE_PKGCONFIG_GEN = ON
openvino> --     THREADING = TBB
openvino> --     ENABLE_TBBBIND_2_5 = ON
openvino> --     ENABLE_INTEL_GNA = ON
openvino> --     ENABLE_IR_V7_READER = ON
openvino> --     ENABLE_GAPI_PREPROCESSING = ON
openvino> --     ENABLE_MULTI = ON
openvino> --     ENABLE_AUTO = ON
openvino> --     ENABLE_AUTO_BATCH = ON
openvino> --     ENABLE_HETERO = ON
openvino> --     ENABLE_TEMPLATE = ON
openvino> --     ENABLE_INTEL_MYRIAD_COMMON = ON
openvino> --     ENABLE_INTEL_MYRIAD = ON
openvino> --     ENABLE_MYRIAD_NO_BOOT = OFF
openvino> --     ENABLE_GAPI_TESTS = OFF
openvino> --     GAPI_TEST_PERF = OFF
openvino> --     ENABLE_MYRIAD_MVNC_TESTS = OFF
openvino> --     ENABLE_DATA = OFF
openvino> --     ENABLE_BEH_TESTS = OFF
openvino> --     ENABLE_FUNCTIONAL_TESTS = OFF
openvino> --     ENABLE_SAMPLES = OFF
openvino> --     ENABLE_OPENCV = ON
openvino> --     ENABLE_V7_SERIALIZE = OFF
openvino> --     ENABLE_TBB_RELEASE_ONLY = ON
openvino> --     ENABLE_SYSTEM_PUGIXML = ON
openvino> --     ENABLE_SYSTEM_TBB = ON
openvino> --     ENABLE_DEBUG_CAPS = OFF
openvino> --     ENABLE_GPU_DEBUG_CAPS = OFF
openvino> --     ENABLE_CPU_DEBUG_CAPS = OFF
openvino> --     ENABLE_OV_ONNX_FRONTEND = ON
openvino> --     ENABLE_OV_PADDLE_FRONTEND = ON
openvino> --     ENABLE_OV_IR_FRONTEND = ON
openvino> --     ENABLE_OV_TF_FRONTEND = ON
openvino> --     ENABLE_SYSTEM_PROTOBUF = OFF
openvino> --     ENABLE_OV_CORE_UNIT_TESTS = OFF
openvino> --     ENABLE_OPENVINO_DEBUG = OFF
openvino> --     ENABLE_REQUIREMENTS_INSTALL = OFF
openvino> -- 
openvino> -- MODELS_PATH=
openvino> CMake Warning at src/plugins/intel_myriad/myriad_dependencies.cmake:125 (message):
openvino>   VPU_OCL_COMPILER is not found.  Some tests will skipped
openvino> Call Stack (most recent call first):
openvino>   cmake/dependencies.cmake:27 (include)
openvino>   CMakeLists.txt:35 (include)
openvino> 
openvino> 
openvino> -- PROJECT ............................... OpenVINO
openvino> -- CMAKE_VERSION ......................... 3.26.4
openvino> -- CMAKE_BINARY_DIR ...................... /build/source
openvino> -- CMAKE_SOURCE_DIR ...................... /build/source
openvino> -- OpenVINO_SOURCE_DIR ................... /build/source
openvino> -- OpenVINO_BINARY_DIR ................... /build/source
openvino> -- CMAKE_GENERATOR ....................... Unix Makefiles
openvino> -- CMAKE_C_COMPILER_ID ................... GNU
openvino> -- CMAKE_CXX_COMPILER_ID ................. GNU
openvino> -- CMAKE_BUILD_TYPE ...................... Release
openvino> -- CMAKE_TOOLCHAIN_FILE .................. 
openvino> -- GLIBC_VERSION....... .................. 2.37
openvino> -- Looking for secure_getenv
openvino> -- Looking for secure_getenv - found
openvino> -- Looking for __secure_getenv
openvino> -- Looking for __secure_getenv - not found
openvino> -- Looking for C++ include unistd.h
openvino> -- Looking for C++ include unistd.h - found
openvino> -- Looking for C++ include stdint.h
openvino> -- Looking for C++ include stdint.h - found
openvino> -- Looking for C++ include sys/types.h
openvino> -- Looking for C++ include sys/types.h - found
openvino> -- Looking for C++ include fnmatch.h
openvino> -- Looking for C++ include fnmatch.h - found
openvino> -- Looking for strtoll
openvino> -- Looking for strtoll - found
openvino> -- The name gflags is an ALIAS for gflags_nothreads_static. It will be exported to the OpenVINODeveloperPackage with the original name.
openvino> -- Protocol Buffers Configuring...
openvino> -- 
openvino> -- 3.18.2.0
openvino> -- Configuration script parsing status [
openvino> --   Description : Protocol Buffers
openvino> --   Version     : 3.18.2.0 (3.18.2)
openvino> --   Contact     : protobuf@googlegroups.com
openvino> -- ]
openvino> -- Performing Test protobuf_HAVE_BUILTIN_ATOMICS
openvino> -- Performing Test protobuf_HAVE_BUILTIN_ATOMICS - Success
openvino> -- Protocol Buffers Configuring done
openvino> -- Found PythonInterp: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/bin/python3 (found version "3.10.12") 
openvino> -- Found PythonLibs: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/lib/libpython3.10.so (found version "3.10.12") 
openvino> Generated: /build/source/thirdparty/onnx/onnx/onnx/onnx_openvino_onnx-ml.proto
openvino> Generated: /build/source/thirdparty/onnx/onnx/onnx/onnx-operators_openvino_onnx-ml.proto
openvino> Generated: /build/source/thirdparty/onnx/onnx/onnx/onnx-data_openvino_onnx.proto
openvino> -- 
openvino> -- ******** Summary ********
openvino> --   CMake version             : 3.26.4
openvino> --   CMake command             : /nix/store/4ldxvm7kkvgqvdh1svid2df2gamc87pj-cmake-3.26.4/bin/cmake
openvino> --   System                    : Linux
openvino> --   C++ compiler              : /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0/bin/g++
openvino> --   C++ compiler version      : 12.2.0
openvino> --   CXX flags                 : -Wsuggest-override  -fsigned-char -ffunction-sections -fdata-sections -fdiagnostics-show-option -Wundef -Wreturn-type -Wunused-variable -Wuninitialized -Winit-self -Wmaybe-uninitialized -Wno-suggest-override -Wnon-virtual-dtor
openvino> --   Build type                : Release
openvino> --   Compile definitions       : IE_BUILD_POSTFIX="";ENABLE_INTEL_CPU=1;__STDC_FORMAT_MACROS
openvino> --   CMAKE_PREFIX_PATH         : /nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0
openvino> --   CMAKE_INSTALL_PREFIX      : /nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0
openvino> --   CMAKE_MODULE_PATH         : /nix/store/w70522xarp021q9srav3f81gnb2bss1g-openvino-2022.3.0/lib/cmake
openvino> -- 
openvino> --   ONNX version              : 1.12.0
openvino> --   ONNX NAMESPACE            : openvino_onnx
openvino> --   ONNX_USE_LITE_PROTO       : ON
openvino> --   USE_PROTOBUF_SHARED_LIBS  : OFF
openvino> --   Protobuf_USE_STATIC_LIBS  : ON
openvino> --   ONNX_DISABLE_EXCEPTIONS   : OFF
openvino> --   ONNX_WERROR               : OFF
openvino> --   ONNX_BUILD_TESTS          : OFF
openvino> --   ONNX_BUILD_BENCHMARKS     : OFF
openvino> --   ONNXIFI_DUMMY_BACKEND     : OFF
openvino> --   ONNXIFI_ENABLE_EXT        : OFF
openvino> -- 
openvino> --   Protobuf compiler         : 
openvino> --   Protobuf includes         : 
openvino> --   Protobuf libraries        : 
openvino> --   BUILD_ONNX_PYTHON         : OFF
openvino> -- /nix/store/kl09gwjk0yalh2win6myp07jy6jzm084-pkg-config-wrapper-0.29.2/bin/pkg-config: tbb (2020.3) is found at /nix/store/zmx64s56i947gbxwh40j8ag3k08m5byj-tbb-2020.3
openvino> -- TBB (2020.3) is found at 
openvino> -- Static tbbbind_2_5 package is found
openvino> -- The name openvino::itt is an ALIAS for itt. It will be exported to the OpenVINODeveloperPackage with the original name.
openvino> -- The name openvino::conditional_compilation is an ALIAS for conditional_compilation. It will be exported to the OpenVINODeveloperPackage with the original name.
openvino> -- The name ngraph::builder is an ALIAS for ngraph_builders. It will be exported to the OpenVINODeveloperPackage with the original name.
openvino> -- The name ngraph::reference is an ALIAS for ngraph_reference. It will be exported to the OpenVINODeveloperPackage with the original name.
openvino> -- The name openvino::core::dev is an ALIAS for ov_core_dev. It will be exported to the OpenVINODeveloperPackage with the original name.
openvino> -- DNNL_TARGET_ARCH: X64
openvino> -- DNNL_LIBRARY_NAME: dnnl
openvino> -- Found OpenMP_C: -fopenmp (found version "4.5") 
openvino> -- Found OpenMP_CXX: -fopenmp (found version "4.5") 
openvino> -- Found OpenMP: TRUE (found version "4.5")  
openvino> -- Could NOT find Doxyrest (missing: DOXYREST_EXECUTABLE) 
openvino> -- Found PythonInterp: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/bin/python3 (found suitable version "3.10.12", minimum required is "2.7") 
openvino> -- Could NOT find Sphinx (missing: SPHINX_EXECUTABLE) 
openvino> -- Found Git: /nix/store/1iknswp1a6lvr9ikf2r459wir2jwzph9-git-2.40.1/bin/git (found version "2.40.1") 
openvino> fatal: not a git repository (or any parent up to mount point /)
openvino> Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
openvino> -- Enabled workload: INFERENCE
openvino> -- Enabled primitives: CONVOLUTION;DECONVOLUTION;CONCAT;LRN;INNER_PRODUCT;MATMUL;POOLING;REDUCTION;REORDER;RNN;SOFTMAX
openvino> -- Enabled primitive CPU ISA: ALL
openvino> -- Enabled primitive GPU ISA: ALL
openvino> -- Primitive cache is disabled
openvino> -- The ASM compiler identification is GNU
openvino> -- Found assembler: /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0/bin/gcc
openvino> -- Found PythonInterp: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/bin/python3 (found suitable version "3.10.12", minimum required is "3") 
openvino> -- Checking for one of the modules 'libusb-1.0'
openvino> -- libusb-1.0 (1.0.26) is found at /nix/store/5rhhw7l5393cbxvl8f4q0dsigjs466sk-libusb-1.0.26
openvino> -- libusb-1.0 (1.0.26) is found at /nix/store/5rhhw7l5393cbxvl8f4q0dsigjs466sk-libusb-1.0.26
openvino> -- The name openvino::runtime::dev is an ALIAS for openvino_dev. It will be exported to the OpenVINODeveloperPackage with the original name.
openvino> -- Found PythonInterp: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/bin/python3 (found suitable version "3.10.12", minimum required is "3.10.12") 
openvino> -- Found PythonLibs: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/lib/libpython3.10.so
openvino> -- Found PythonLibs: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/lib/libpython3.10.so (found suitable exact version "3.10.12") 
openvino> CMake Warning at cmake/developer_package/python_requirements.cmake:108 (message):
openvino>   Python requirement file
openvino>   /build/source/src/bindings/python/wheel/requirements-dev.txt is not
openvino>   installed,
openvino> Call Stack (most recent call first):
openvino>   src/bindings/python/CMakeLists.txt:129 (ov_check_pip_packages)
openvino> 
openvino> 
openvino> -- Performing Test HAS_FLTO
openvino> -- Performing Test HAS_FLTO - Success
openvino> -- Python version=python3.10
openvino> -- Python version=python3.10
openvino> -- Found Cython: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/bin/cython  
openvino> -- Found PythonInterp: /nix/store/bgdi48xlkq829rvx6mh406w29a4288h6-python3-3.10.12-env/bin/python3 (found suitable version "3.10.12", minimum required is "3") 
openvino> -- Found Cython version 0.29.34
openvino> -- Register template to be built in build-modules/template
openvino> -- Register template_extension to be built in build-modules/template_extension
openvino> CMake Error at /nix/store/4ldxvm7kkvgqvdh1svid2df2gamc87pj-cmake-3.26.4/share/cmake-3.26/Modules/FindOpenCL.cmake:51 (if):
openvino>   if given arguments:
openvino> 
openvino>     "EXISTS" "/build/source/thirdparty/ocl/cl_headers" "/build/source/thirdparty/ocl/clhpp_headers/include/Headers/cl.h"
openvino> 
openvino>   Unknown arguments specified
openvino> Call Stack (most recent call first):
openvino>   /nix/store/4ldxvm7kkvgqvdh1svid2df2gamc87pj-cmake-3.26.4/share/cmake-3.26/Modules/FindOpenCL.cmake:95 (_FIND_OPENCL_VERSION)
openvino>   docs/snippets/CMakeLists.txt:24 (find_package)
openvino> 
openvino> 
openvino> -- Configuring incomplete, errors occurred!
