From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-lldb: 1.6.10 -> 1.7.4
Date: Wed, 14 Sep 2022 00:41:48 +0000
Message-ID: <191133.c1246092796@nixpkgs.nixlore.dev>
In-Reply-To: <191133@nixpkgs.nixlore.dev>
References: <191133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191133#issuecomment-1246092796
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I forgot that `overrideAttrs` doesn't propagate my overriding of `monorepoSrc`, and it was indeed building upstream LLDB 14 previously. https://github.com/NixOS/nixpkgs/pull/191133/commits/018fda22f3d35f913b42e2f233a42bff48cc5f55 addresses this but now it no longer compiles.

nix log
<pre>
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3x1653qki8ggkmfyqkcc10hjikdsvaxb-lldb-vadimcn-src-14.0.6
source root is lldb-vadimcn-src-14.0.6/lldb
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/5b59lq7p07k6lmw59j6mf2p05ys9yrnv-procfs.patch
patching file source/Plugins/Process/Linux/Procfs.h
Hunk #1 succeeded at 10 (offset -1 lines).
applying patch /nix/store/hkmq1snw0hykylmgnwirk46h62zg74mx-resource-dir.patch
patching file cmake/modules/LLDBConfig.cmake
Hunk #1 succeeded at 263 (offset 6 lines).
applying patch /nix/store/j0p3kwqar11irrs4zb12ka6fzi460qa3-gnu-install-dirs.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 10 with fuzz 2 (offset -2 lines).
patching file cmake/modules/AddLLDB.cmake
patching file tools/intel-features/CMakeLists.txt
applying patch /nix/store/2hg0sg0w93hq9ljx3m94fg348grpz03x-fix-python-installation.patch
patching file bindings/python/CMakeLists.txt
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/q03acycacv5y8y6zsczcxs5254igiwc0-lldb-vadimcn-14.0.6-lib/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/q03acycacv5y8y6zsczcxs5254igiwc0-lldb-vadimcn-14.0.6-lib/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/q03acycacv5y8y6zsczcxs5254igiwc0-lldb-vadimcn-14.0.6-lib/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/03px0b4k0xw4xbvvg6bvdpw1zp6q2fsz-lldb-vadimcn-14.0.6/share/doc/lldb -DCMAKE_INSTALL_INFODIR=/nix/store/03px0b4k0xw4xbvvg6bvdpw1zp6q2fsz-lldb-vadimcn-14.0.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/03px0b4k0xw4xbvvg6bvdpw1zp6q2fsz-lldb-vadimcn-14.0.6/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/mfsz7nb0lc3x3182l82vlr75620w5yz2-lldb-vadimcn-14.0.6-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mfsz7nb0lc3x3182l82vlr75620w5yz2-lldb-vadimcn-14.0.6-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/03px0b4k0xw4xbvvg6bvdpw1zp6q2fsz-lldb-vadimcn-14.0.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/03px0b4k0xw4xbvvg6bvdpw1zp6q2fsz-lldb-vadimcn-14.0.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/q03acycacv5y8y6zsczcxs5254igiwc0-lldb-vadimcn-14.0.6-lib/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/k6yka69n28j47wjhm14h41r2kbv262y6-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/k6yka69n28j47wjhm14h41r2kbv262y6-gcc-wrapper-11.3.0/bin/ranlib -DCMAKE_AR=/nix/store/k6yka69n28j47wjhm14h41r2kbv262y6-gcc-wrapper-11.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/03px0b4k0xw4xbvvg6bvdpw1zp6q2fsz-lldb-vadimcn-14.0.6 -DLLDB_INCLUDE_TESTS=NO -DLLVM_ENABLE_RTTI=OFF -DClang_DIR=/nix/store/qm05p81gqavwa8xsx2vknrx41flklhai-clang-14.0.6-dev/lib/cmake -DLLVM_EXTERNAL_LIT=/nix/store/d88rn233yh1hlz3a6qx3pms3qm6mirc9-lit-14.0.0/bin/lit -DLLDB_CODESIGN_IDENTITY=
-- The C compiler identification is GNU 11.3.0
-- The CXX compiler identification is GNU 11.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/k6yka69n28j47wjhm14h41r2kbv262y6-gcc-wrapper-11.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/k6yka69n28j47wjhm14h41r2kbv262y6-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
-- Performing Test Terminfo_LINKABLE
-- Performing Test Terminfo_LINKABLE - Success
-- Found Terminfo: /nix/store/9yj3jdmm5g0jfbcmhxg0bqd75yjhlx9g-ncurses-6.3-p20220507/lib/libtinfo.so
-- Found ZLIB: /nix/store/jyiybh44fcvypizjnl3yrffqr8mndhid-zlib-1.2.12/lib/libz.so (found version "1.2.12")
-- Found LibXml2: /nix/store/a60blj59rlczhf411gr1lb9ghiy56mgy-libxml2-2.9.14/lib/libxml2.so (found version "2.9.14")
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
-- Linker detection: GNU ld
-- Performing Test C_SUPPORTS_FPIC
-- Performing Test C_SUPPORTS_FPIC - Success
-- Performing Test CXX_SUPPORTS_FPIC
-- Performing Test CXX_SUPPORTS_FPIC - Success
-- Building with -fPIC
-- Performing Test C_SUPPORTS_FNO_SEMANTIC_INTERPOSITION
-- Performing Test C_SUPPORTS_FNO_SEMANTIC_INTERPOSITION - Success
-- Performing Test CXX_SUPPORTS_FNO_SEMANTIC_INTERPOSITION
-- Performing Test CXX_SUPPORTS_FNO_SEMANTIC_INTERPOSITION - Success
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG - Success
-- Performing Test C_SUPPORTS_WERROR_DATE_TIME
-- Performing Test C_SUPPORTS_WERROR_DATE_TIME - Success
-- Performing Test CXX_SUPPORTS_WERROR_DATE_TIME
-- Performing Test CXX_SUPPORTS_WERROR_DATE_TIME - Success
-- Performing Test C_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW
-- Performing Test C_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW - Failed
-- Performing Test CXX_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW
-- Performing Test CXX_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW - Failed
-- Performing Test CXX_SUPPORTS_MISSING_FIELD_INITIALIZERS_FLAG
-- Performing Test CXX_SUPPORTS_MISSING_FIELD_INITIALIZERS_FLAG - Success
-- Performing Test C_SUPPORTS_IMPLICIT_FALLTHROUGH_FLAG
-- Performing Test C_SUPPORTS_IMPLICIT_FALLTHROUGH_FLAG - Success
-- Performing Test CXX_SUPPORTS_IMPLICIT_FALLTHROUGH_FLAG
-- Performing Test CXX_SUPPORTS_IMPLICIT_FALLTHROUGH_FLAG - Success
-- Performing Test C_SUPPORTS_COVERED_SWITCH_DEFAULT_FLAG
-- Performing Test C_SUPPORTS_COVERED_SWITCH_DEFAULT_FLAG - Failed
-- Performing Test CXX_SUPPORTS_COVERED_SWITCH_DEFAULT_FLAG
-- Performing Test CXX_SUPPORTS_COVERED_SWITCH_DEFAULT_FLAG - Failed
-- Performing Test CXX_SUPPORTS_CLASS_MEMACCESS_FLAG
-- Performing Test CXX_SUPPORTS_CLASS_MEMACCESS_FLAG - Success
-- Performing Test CXX_SUPPORTS_REDUNDANT_MOVE_FLAG
-- Performing Test CXX_SUPPORTS_REDUNDANT_MOVE_FLAG - Success
-- Performing Test CXX_SUPPORTS_PESSIMIZING_MOVE_FLAG
-- Performing Test CXX_SUPPORTS_PESSIMIZING_MOVE_FLAG - Success
-- Performing Test CXX_SUPPORTS_NOEXCEPT_TYPE_FLAG
-- Performing Test CXX_SUPPORTS_NOEXCEPT_TYPE_FLAG - Success
-- Performing Test CXX_WONT_WARN_ON_FINAL_NONVIRTUALDTOR
-- Performing Test CXX_WONT_WARN_ON_FINAL_NONVIRTUALDTOR - Failed
-- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG
-- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG - Success
-- Performing Test CXX_WSUGGEST_OVERRIDE_ALLOWS_ONLY_FINAL
-- Performing Test CXX_WSUGGEST_OVERRIDE_ALLOWS_ONLY_FINAL - Success
-- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP
-- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP - Failed
-- Performing Test C_SUPPORTS_STRING_CONVERSION_FLAG
-- Performing Test C_SUPPORTS_STRING_CONVERSION_FLAG - Failed
-- Performing Test CXX_SUPPORTS_STRING_CONVERSION_FLAG
-- Performing Test CXX_SUPPORTS_STRING_CONVERSION_FLAG - Failed
-- Performing Test C_SUPPORTS_MISLEADING_INDENTATION_FLAG
-- Performing Test C_SUPPORTS_MISLEADING_INDENTATION_FLAG - Success
-- Performing Test CXX_SUPPORTS_MISLEADING_INDENTATION_FLAG
-- Performing Test CXX_SUPPORTS_MISLEADING_INDENTATION_FLAG - Success
-- Performing Test C_SUPPORTS_FNO_FUNCTION_SECTIONS
-- Performing Test C_SUPPORTS_FNO_FUNCTION_SECTIONS - Success
-- Performing Test C_SUPPORTS_FFUNCTION_SECTIONS
-- Performing Test C_SUPPORTS_FFUNCTION_SECTIONS - Success
-- Performing Test CXX_SUPPORTS_FFUNCTION_SECTIONS
-- Performing Test CXX_SUPPORTS_FFUNCTION_SECTIONS - Success
-- Performing Test C_SUPPORTS_FDATA_SECTIONS
-- Performing Test C_SUPPORTS_FDATA_SECTIONS - Success
-- Performing Test CXX_SUPPORTS_FDATA_SECTIONS
-- Performing Test CXX_SUPPORTS_FDATA_SECTIONS - Success
-- Looking for os_signpost_interval_begin
-- Looking for os_signpost_interval_begin - not found
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB - Success
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
-- Performing Test LLVM_HAS_ATOMICS
-- Performing Test LLVM_HAS_ATOMICS - Success
-- Found LibEdit: /nix/store/1vd7c5cfwmqm80qbs4a579gawj8jhra5-libedit-20210910-3.1-dev/include (found version ".")
-- Enable editline support in LLDB: TRUE
-- Looking for cbreak in /nix/store/9yj3jdmm5g0jfbcmhxg0bqd75yjhlx9g-ncurses-6.3-p20220507/lib/libncurses.so
-- Looking for cbreak in /nix/store/9yj3jdmm5g0jfbcmhxg0bqd75yjhlx9g-ncurses-6.3-p20220507/lib/libncurses.so - found
-- Looking for nodelay in /nix/store/9yj3jdmm5g0jfbcmhxg0bqd75yjhlx9g-ncurses-6.3-p20220507/lib/libncurses.so
-- Looking for nodelay in /nix/store/9yj3jdmm5g0jfbcmhxg0bqd75yjhlx9g-ncurses-6.3-p20220507/lib/libncurses.so - found
-- Found CursesAndPanel: /nix/store/axr1pjba64p3afs2frkhb1ym2p20pid1-ncurses-6.3-p20220507-dev/include
-- Enable curses support in LLDB: TRUE
-- Could NOT find LibLZMA (missing: LIBLZMA_LIBRARY LIBLZMA_INCLUDE_DIR LIBLZMA_HAS_AUTO_DECODER LIBLZMA_HAS_EASY_ENCODER LIBLZMA_HAS_LZMA_PRESET)
-- Enable LZMA compression support in LLDB: FALSE
-- Found SWIG: /nix/store/ipi7r6vak09f2iq3yglcmlsc0wxhi6zv-swig-3.0.12/bin/swig (found suitable version "3.0.12", minimum required is "3.0")
-- Could NOT find Lua (missing: LUA_LIBRARIES LUA_INCLUDE_DIR) (Required is exact version "5.3")
-- Could NOT find LuaAndSwig (missing: LUA_LIBRARIES LUA_INCLUDE_DIR)
-- Enable Lua scripting support in LLDB: FALSE
-- Found Python3: /nix/store/sz0j8k8ljh7y8qgyfxgqb3ws11bcy4gs-python3-3.10.6/bin/python3.10 (found version "3.10.6") found components: Interpreter Development Development.Module Development.Embed
-- Found PythonAndSwig: /nix/store/sz0j8k8ljh7y8qgyfxgqb3ws11bcy4gs-python3-3.10.6/lib/libpython3.10.so
-- Enable Python scripting support in LLDB: TRUE
-- Found LibXml2: /nix/store/a60blj59rlczhf411gr1lb9ghiy56mgy-libxml2-2.9.14/lib/libxml2.so (found suitable version "2.9.14", minimum required is "2.8")
-- Enable Libxml 2 support in LLDB: TRUE
-- Enable libfbsdvmcore support in LLDB: 0
-- Looking for el_winsertstr
-- Looking for el_winsertstr - found
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of el_rfunc_t
-- Check size of el_rfunc_t - done
-- Performing Test CXX_SUPPORTS_NO_DEPRECATED_DECLARATIONS
-- Performing Test CXX_SUPPORTS_NO_DEPRECATED_DECLARATIONS - Success
-- Performing Test CXX_SUPPORTS_NO_UNKNOWN_PRAGMAS
-- Performing Test CXX_SUPPORTS_NO_UNKNOWN_PRAGMAS - Success
-- Performing Test CXX_SUPPORTS_NO_STRICT_ALIASING
-- Performing Test CXX_SUPPORTS_NO_STRICT_ALIASING - Success
-- Performing Test CXX_SUPPORTS_NO_DEPRECATED_REGISTER
-- Performing Test CXX_SUPPORTS_NO_DEPRECATED_REGISTER - Success
-- Performing Test CXX_SUPPORTS_NO_VLA_EXTENSION
-- Performing Test CXX_SUPPORTS_NO_VLA_EXTENSION - Success
-- LLDB version: 14.0.6
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Looking for ppoll
-- Looking for ppoll - found
-- Looking for ptsname_r
-- Looking for ptsname_r - found
-- Looking for accept4
-- Looking for accept4 - found
-- Looking for termios.h
-- Looking for termios.h - found
-- Looking for include files sys/types.h, sys/event.h
-- Looking for include files sys/types.h, sys/event.h - not found
-- Looking for process_vm_readv
-- Looking for process_vm_readv - found
-- Looking for __NR_process_vm_readv
-- Looking for __NR_process_vm_readv - found
-- Looking for compression_encode_buffer in compression
-- Looking for compression_encode_buffer in compression - not found
-- Skipping FreeBSDKernel plugin due to missing libfbsdvmcore
-- Could NOT find Git (missing: GIT_EXECUTABLE)
[0m-- Symbols (liblldb): exporting all symbols from the lldb namespace[0m
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
-- Configuring done
-- Generating done
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    LLDB_CODESIGN_IDENTITY
    LLVM_EXTERNAL_LIT

[0m
-- Build files have been written to: /build/lldb-vadimcn-src-14.0.6/lldb/build
cmake: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j32 -l32 SHELL=/nix/store/p7bpdnxqd3i5hwm92mrscf7mvxk66404-bash-5.1-p16/bin/bash
[  0%] [34m[1mGenerating VCSVersion.inc[0m
[  0%] [32mBuilding CXX object tools/argdumper/CMakeFiles/lldb-argdumper.dir/argdumper.cpp.o[0m
[  0%] [32mBuilding CXX object utils/TableGen/CMakeFiles/obj.lldb-tblgen.dir/LLDBOptionDefEmitter.cpp.o[0m
[  0%] Built target clang-tablegen-targets
[  0%] [32mBuilding CXX object utils/TableGen/CMakeFiles/obj.lldb-tblgen.dir/LLDBPropertyDefEmitter.cpp.o[0m
[  0%] Built target intrinsics_gen
[  1%] [34m[1mGenerating ../../bin/lldb-python[0m
[  1%] [34m[1mCreating export file for liblldb[0m
[  1%] [32mBuilding CXX object utils/TableGen/CMakeFiles/obj.lldb-tblgen.dir/LLDBTableGen.cpp.o[0m
[  1%] [32mBuilding CXX object utils/TableGen/CMakeFiles/obj.lldb-tblgen.dir/LLDBTableGenUtils.cpp.o[0m
[  1%] [34m[1mBuilding Options.inc...[0m
[  2%] [34m[1mBuilding LLGSOptions.inc...[0m
[  2%] [34m[1mBuilding LLDB Python wrapper[0m
[  2%] [32mBuilding CXX object tools/lldb-instr/CMakeFiles/lldb-instr.dir/Instrument.cpp.o[0m
[  2%] [34m[1mBuilding Options.inc...[0m
[  2%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/ArchSpec.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Args.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Broadcaster.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Baton.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/CompletionRequest.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Connection.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/ConstString.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/DataBufferHeap.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/DataEncoder.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/DataBufferLLVM.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/DataExtractor.cpp.o[0m
[  3%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Event.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Environment.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/FileSpec.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/GDBRemote.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/IOObject.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Listener.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/LLDBAssert.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Log.cpp.o[0m
[  4%] Built target lldb-python-wrapper
[  4%] Built target LLDBVSCodeOptionsTableGen
[  4%] Built target LLGSOptionsTableGen
[  4%] Built target liblldb_exports
[  4%] Built target LLDBOptionsTableGen
[  4%] [32mBuilding CXX object source/Version/CMakeFiles/lldbVersion.dir/Version.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/NameMatches.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Logging.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/RegisterValue.cpp.o[0m
[  4%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/RegularExpression.cpp.o[0m
[  5%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/ProcessInfo.cpp.o[0m
[  5%] [32m[1mLinking CXX static library ../../lib/liblldbVersion.a[0m
[  5%] Built target lldbVersion
[  5%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Reproducer.cpp.o[0m
[  5%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Instrumentation.cpp.o[0m
[  5%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/ReproducerProvider.cpp.o[0m
[  5%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Scalar.cpp.o[0m
[  5%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/SelectHelper.cpp.o[0m
[  5%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/State.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Stream.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Status.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/StreamCallback.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/StreamString.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/StringExtractor.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/StringExtractorGDBRemote.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/StringList.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/StringLexer.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/StructuredData.cpp.o[0m
[  6%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/TildeExpressionResolver.cpp.o[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/Timer.cpp.o[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/TraceGDBRemotePackets.cpp.o[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/TraceIntelPTGDBRemotePackets.cpp.o[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/UnimplementedError.cpp.o[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/UUID.cpp.o[0m
[  7%] [32m[1mLinking CXX executable ../../bin/lldb-argdumper[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/UriParser.cpp.o[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/UserID.cpp.o[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/UserIDResolver.cpp.o[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/VASprintf.cpp.o[0m
[  7%] Built target obj.lldb-tblgen
[  7%] [32m[1mLinking CXX executable ../../bin/lldb-tblgen[0m
[  7%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/VMRange.cpp.o[0m
[  8%] [32mBuilding CXX object source/Utility/CMakeFiles/lldbUtility.dir/XcodeSDK.cpp.o[0m
[  8%] Built target lldb-tblgen
[  8%] [34m[1mBuilding CommandOptions.inc...[0m
[  8%] [34m[1mBuilding CorePropertiesEnum.inc...[0m
[  8%] [34m[1mBuilding CoreProperties.inc...[0m
[  8%] [34m[1mBuilding InterpreterProperties.inc...[0m
[  8%] [34m[1mBuilding InterpreterPropertiesEnum.inc...[0m
[  8%] Built target LLDBCorePropertiesGen
[  8%] Built target LLDBInterpreterPropertiesEnumGen
[  8%] Built target LLDBInterpreterPropertiesGen
[  8%] Built target LLDBCorePropertiesEnumGen
[  8%] Built target LLDBOptionsGen
[  8%] [34m[1mBuilding PlatformMacOSXProperties.inc...[0m
[  8%] [34m[1mBuilding TargetProperties.inc...[0m
[  8%] [34m[1mBuilding SymbolFileDWARFPropertiesEnum.inc...[0m
[  9%] [34m[1mBuilding TargetPropertiesEnum.inc...[0m
[  9%] [34m[1mBuilding SymbolFileDWARFProperties.inc...[0m
[  9%] Built target LLDBTargetPropertiesGen
[  9%] Built target LLDBPluginSymbolFileDWARFPropertiesEnumGen
[  9%] Built target LLDBPluginPlatformMacOSXPropertiesGen
[  9%] Built target LLDBPluginSymbolFileDWARFPropertiesGen
[  9%] Built target LLDBTargetPropertiesEnumGen
[  9%] [34m[1mBuilding PlatformMacOSXPropertiesEnum.inc...[0m
[  9%] [34m[1mBuilding DynamicLoaderDarwinKernelPropertiesEnum.inc...[0m
[  9%] [34m[1mBuilding DynamicLoaderDarwinKernelProperties.inc...[0m
[  9%] [34m[1mBuilding ProcessGDBRemotePropertiesEnum.inc...[0m
[  9%] [34m[1mBuilding ProcessGDBRemoteProperties.inc...[0m
[ 10%] [34m[1mBuilding JITLoaderGDBProperties.inc...[0m
[ 10%] Built target LLDBPluginPlatformMacOSXPropertiesEnumGen
[ 10%] Built target LLDBPluginDynamicLoaderDarwinKernelPropertiesEnumGen
[ 10%] Built target LLDBPluginProcessGDBRemotePropertiesEnumGen
[ 10%] Built target LLDBPluginProcessGDBRemotePropertiesGen
[ 10%] Built target LLDBPluginDynamicLoaderDarwinKernelPropertiesGen
[ 10%] Built target LLDBPluginJITLoaderGDBPropertiesGen
[ 10%] [34m[1mBuilding JITLoaderGDBPropertiesEnum.inc...[0m
[ 10%] [34m[1mBuilding PlatformQemuUserProperties.inc...[0m
[ 10%] [34m[1mBuilding PlatformQemuUserPropertiesEnum.inc...[0m
[ 10%] [34m[1mBuilding StructuredDataDarwinLogPropertiesEnum.inc...[0m
[ 10%] Built target LLDBPluginJITLoaderGDBPropertiesEnumGen
[ 10%] [34m[1mBuilding StructuredDataDarwinLogProperties.inc...[0m
[ 10%] [34m[1mBuilding TraceExporterCTFCommandOptions.inc...[0m
[ 10%] Built target LLDBPluginPlatformQemuUserPropertiesEnumGen
[ 10%] Built target LLDBPluginStructuredDataDarwinLogPropertiesEnumGen
[ 10%] Built target LLDBPluginPlatformQemuUserPropertiesGen
[ 10%] Built target LLDBPluginStructuredDataDarwinLogPropertiesGen
[ 10%] Built target TraceExporterCTFOptionsGen
[ 10%] Built target lldb-argdumper
[ 10%] [32m[1mLinking CXX static library ../../lib/liblldbUtility.a[0m
[ 10%] Built target lldbUtility
[ 10%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/FileAction.cpp.o[0m
[ 10%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/File.cpp.o[0m
[ 10%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/Host.cpp.o[0m
[ 10%] [32mBuilding CXX object source/Plugins/Platform/QemuUser/CMakeFiles/lldbPluginPlatformQemuUser.dir/PlatformQemuUser.cpp.o[0m
[ 10%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/FileCache.cpp.o[0m
[ 10%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/FileSystem.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/GetOptInc.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/HostThread.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/HostProcess.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/HostInfoBase.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/LZMA.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/HostNativeThreadBase.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/MainLoop.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/LockFileBase.cpp.o[0m
[ 11%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/MonitoringProcessLauncher.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/NativeProcessProtocol.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/NativeRegisterContext.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/NativeThreadProtocol.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/NativeWatchpointList.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/OptionParser.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/PipeBase.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/ProcessLaunchInfo.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/ProcessRunLock.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/PseudoTerminal.cpp.o[0m
[ 12%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/SocketAddress.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/Socket.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/TCPSocket.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/Terminal.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/ThreadLauncher.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/UDPSocket.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/XML.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/common/Editline.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/ConnectionFileDescriptorPosix.cpp.o[0m
[ 13%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/DomainSocket.cpp.o[0m
[ 13%] Built target swig_wrapper_python
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/FileSystemPosix.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/HostInfoPosix.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/HostThreadPosix.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/HostProcessPosix.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/LockFilePosix.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/PipePosix.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/posix/ProcessLauncherPosixFork.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/linux/AbstractSocket.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/linux/Host.cpp.o[0m
[ 14%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/linux/HostInfoLinux.cpp.o[0m
[ 15%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/linux/LibcGlue.cpp.o[0m
[ 15%] [32mBuilding CXX object source/Host/CMakeFiles/lldbHost.dir/linux/Support.cpp.o[0m
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:[m[K In function '[01m[Kbool GetStatusInfo(pid_t, lldb_private::ProcessInstanceInfo&, {anonymous}::ProcessState&, pid_t&, pid_t&)[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:93:37:[m[K [01;35m[Kwarning: [m[K'[01m[KPPid[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
   93 |       [01;35m[KProcessInfo.SetParentProcessID(PPid)[m[K;
      |       [01;35m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~[m[K
In file included from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:24[m[K:
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Utility/ProcessInfo.h:131:50:[m[K [01;35m[Kwarning: [m[K'[01m[KEUid[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
  131 |   void SetEffectiveUserID(uint32_t uid) { [01;35m[Km_euid = uid[m[K; }
      |                                           [01;35m[K~~~~~~~^~~~~[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:83:22:[m[K [01;36m[Knote: [m[K'[01m[KEUid[m[K' was declared here
   83 |       uint32_t RUid, [01;36m[KEUid[m[K;
      |                      [01;36m[K^~~~[m[K
In file included from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:24[m[K:
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Utility/ProcessInfo.h:57:40:[m[K [01;35m[Kwarning: [m[K'[01m[KRUid[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
   57 |   void SetUserID(uint32_t uid) { [01;35m[Km_uid = uid[m[K; }
      |                                  [01;35m[K~~~~~~^~~~~[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:83:16:[m[K [01;36m[Knote: [m[K'[01m[KRUid[m[K' was declared here
   83 |       uint32_t [01;36m[KRUid[m[K, EUid;
      |                [01;36m[K^~~~[m[K
In file included from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:24[m[K:
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Utility/ProcessInfo.h:133:51:[m[K [01;35m[Kwarning: [m[K'[01m[KEGid[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
  133 |   void SetEffectiveGroupID(uint32_t gid) { [01;35m[Km_egid = gid[m[K; }
      |                                            [01;35m[K~~~~~~~^~~~~[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:73:22:[m[K [01;36m[Knote: [m[K'[01m[KEGid[m[K' was declared here
   73 |       uint32_t RGid, [01;36m[KEGid[m[K;
      |                      [01;36m[K^~~~[m[K
In file included from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:24[m[K:
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Utility/ProcessInfo.h:59:41:[m[K [01;35m[Kwarning: [m[K'[01m[KRGid[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
   59 |   void SetGroupID(uint32_t gid) { [01;35m[Km_gid = gid[m[K; }
      |                                   [01;35m[K~~~~~~^~~~~[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Host/linux/Host.cpp:73:16:[m[K [01;36m[Knote: [m[K'[01m[KRGid[m[K' was declared here
   73 |       uint32_t [01;36m[KRGid[m[K, EGid;
      |                [01;36m[K^~~~[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[ 15%] [32m[1mLinking CXX static library ../../lib/liblldbHost.a[0m
[ 15%] Built target lldbHost
[ 15%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/DynamicRegisterInfo.cpp.o[0m
[ 15%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ABI.cpp.o[0m
[ 15%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ExecutionContext.cpp.o[0m
[ 15%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/AssertFrameRecognizer.cpp.o[0m
[ 15%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/InstrumentationRuntimeStopInfo.cpp.o[0m
[ 16%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/JITLoaderList.cpp.o[0m
[ 16%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/InstrumentationRuntime.cpp.o[0m
[ 16%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Language.cpp.o[0m
[ 16%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/JITLoader.cpp.o[0m
[ 16%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Memory.cpp.o[0m
[ 16%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/LanguageRuntime.cpp.o[0m
[ 16%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/MemoryRegionInfo.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/MemoryTagMap.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/MemoryHistory.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ModuleCache.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/PathMappingList.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/OperatingSystem.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Platform.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Process.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Queue.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/QueueItem.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ProcessTrace.cpp.o[0m
[ 17%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/QueueList.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/RegisterContext.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/RegisterContextUnwind.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/RegisterNumber.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/RemoteAwarePlatform.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/SectionLoadList.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/SectionLoadHistory.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/StackFrame.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/StackFrameList.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/StackFrameRecognizer.cpp.o[0m
[ 18%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/StackID.cpp.o[0m
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Statistics.cpp.o[0m
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/StopInfo.cpp.o[0m
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/StructuredDataPlugin.cpp.o[0m
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/SystemRuntime.cpp.o[0m
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Target.cpp.o[0m
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/TargetList.cpp.o[0m
[ 19%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginPlatformQemuUser.a[0m
[ 19%] Built target lldbPluginPlatformQemuUser
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Thread.cpp.o[0m
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadCollection.cpp.o[0m
[ 19%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadList.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlan.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanBase.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanCallFunction.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanCallFunctionUsingABI.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanCallOnFunctionExit.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanCallUserExpression.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanPython.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanRunToAddress.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanShouldStopHere.cpp.o[0m
[ 20%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStepInRange.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStepInstruction.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStepOut.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStepOverBreakpoint.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStepOverRange.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStepRange.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStepThrough.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStepUntil.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanTracer.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadPlanStack.cpp.o[0m
[ 21%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/ThreadSpec.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/Trace.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/TraceCursor.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/TraceExporter.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/TraceInstructionDumper.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/UnixSignals.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/UnwindAssembly.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Target/CMakeFiles/lldbTarget.dir/UnwindLLDB.cpp.o[0m
[ 22%] [32m[1mLinking CXX executable ../../bin/lldb-instr[0m
[ 22%] Built target lldb-instr
[ 22%] [32m[1mLinking CXX static library ../../lib/liblldbTarget.a[0m
[ 22%] Built target lldbTarget
[ 22%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/ArmUnwindInfo.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/CompactUnwindInfo.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/CompileUnit.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/Block.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/CompilerDecl.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/CompilerDeclContext.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/DebugMacros.cpp.o[0m
[ 22%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/DWARFCallFrameInfo.cpp.o[0m
[ 23%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/CompilerType.cpp.o[0m
[ 23%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/DeclVendor.cpp.o[0m
[ 23%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/FuncUnwinders.cpp.o[0m
[ 23%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/LocateSymbolFile.cpp.o[0m
[ 23%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/LineEntry.cpp.o[0m
[ 23%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/Function.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/ObjectFile.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/LineTable.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/PostfixExpression.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/Symbol.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/SymbolContext.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/SymbolVendor.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/SymbolFile.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/Symtab.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/Type.cpp.o[0m
[ 24%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/TypeList.cpp.o[0m
[ 25%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/TypeSystem.cpp.o[0m
[ 25%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/TypeMap.cpp.o[0m
[ 25%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/UnwindPlan.cpp.o[0m
[ 25%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/UnwindTable.cpp.o[0m
[ 25%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/Variable.cpp.o[0m
[ 25%] [32mBuilding CXX object source/Symbol/CMakeFiles/lldbSymbol.dir/VariableList.cpp.o[0m
[ 25%] [32m[1mLinking CXX static library ../../lib/liblldbSymbol.a[0m
[ 25%] Built target lldbSymbol
[ 25%] [32mBuilding CXX object source/Plugins/TypeSystem/Clang/CMakeFiles/lldbPluginTypeSystemClang.dir/TypeSystemClang.cpp.o[0m
[ 25%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginTypeSystemClang.a[0m
[ 25%] Built target lldbPluginTypeSystemClang
[ 25%] [32mBuilding CXX object source/Plugins/SymbolFile/PDB/CMakeFiles/lldbPluginSymbolFilePDB.dir/PDBASTParser.cpp.o[0m
[ 26%] [32mBuilding CXX object source/Plugins/SymbolFile/PDB/CMakeFiles/lldbPluginSymbolFilePDB.dir/SymbolFilePDB.cpp.o[0m
[ 26%] [32mBuilding CXX object source/Plugins/SymbolFile/PDB/CMakeFiles/lldbPluginSymbolFilePDB.dir/PDBLocationToDWARFExpression.cpp.o[0m
[ 26%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginSymbolFilePDB.a[0m
[ 26%] Built target lldbPluginSymbolFilePDB
[ 26%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/CodeViewRegisterMapping.cpp.o[0m
[ 26%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/DWARFLocationExpression.cpp.o[0m
[ 26%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/CompileUnitIndex.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/PdbAstBuilder.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/PdbFPOProgramToDWARFExpression.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/PdbIndex.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/PdbSymUid.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/PdbUtil.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/SymbolFileNativePDB.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/NativePDB/CMakeFiles/lldbPluginSymbolFileNativePDB.dir/UdtRecordCompleter.cpp.o[0m
[ 27%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginSymbolFileNativePDB.a[0m
[ 27%] Built target lldbPluginSymbolFileNativePDB
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/AppleDWARFIndex.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DIERef.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DebugNamesDWARFIndex.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFAbbreviationDeclaration.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFAttribute.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFASTParserRust.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFASTParserClang.cpp.o[0m
[ 27%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFBaseDIE.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFCompileUnit.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDebugAranges.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFContext.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDataExtractor.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDebugAbbrev.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDebugInfoEntry.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDebugArangeSet.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDebugInfo.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDebugRanges.cpp.o[0m
[ 28%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDebugMacro.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDeclContext.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDefines.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFDIE.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFFormValue.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFIndex.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFTypeUnit.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/DWARFUnit.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/HashedNameToDIE.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/LogChannelDWARF.cpp.o[0m
[ 29%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/ManualDWARFIndex.cpp.o[0m
[ 30%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/NameToDIE.cpp.o[0m
[ 30%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/SymbolFileDWARF.cpp.o[0m
[ 30%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/SymbolFileDWARFDwo.cpp.o[0m
[ 30%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/SymbolFileDWARFDebugMap.cpp.o[0m
[ 30%] [32mBuilding CXX object source/Plugins/SymbolFile/DWARF/CMakeFiles/lldbPluginSymbolFileDWARF.dir/UniqueDWARFASTType.cpp.o[0m
[ 30%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginSymbolFileDWARF.a[0m
[ 30%] Built target lldbPluginSymbolFileDWARF
[ 30%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/AuxVector.cpp.o[0m
[ 30%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/GDBRemoteSignals.cpp.o[0m
[ 30%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/FreeBSDSignals.cpp.o[0m
[ 30%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/HistoryThread.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/InferiorCallPOSIX.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/LinuxProcMaps.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/LinuxSignals.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/HistoryUnwind.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/MemoryTagManagerAArch64MTE.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/NativeProcessSoftwareSingleStep.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/MipsLinuxSignals.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/NativeRegisterContextRegisterInfo.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/NativeRegisterContextDBReg_x86.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/NativeRegisterContextDBReg_arm64.cpp.o[0m
[ 31%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/NetBSDSignals.cpp.o[0m
[ 32%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContext_x86.cpp.o[0m
[ 32%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextDarwin_arm.cpp.o[0m
[ 32%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextDarwin_i386.cpp.o[0m
[ 32%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextDarwin_x86_64.cpp.o[0m
[ 32%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextDarwin_arm64.cpp.o[0m
[ 32%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextDummy.cpp.o[0m
[ 32%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextFreeBSD_i386.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextFreeBSD_x86_64.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextFreeBSD_mips64.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextHistory.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextFreeBSD_powerpc.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextLinux_i386.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextLinux_x86_64.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextLinux_s390x.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextMach_arm.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextMach_i386.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextMach_x86_64.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextMemory.cpp.o[0m
[ 33%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextNetBSD_i386.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextNetBSD_x86_64.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextOpenBSD_i386.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextOpenBSD_x86_64.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextPOSIX_arm.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextPOSIX_arm64.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextPOSIX_mips64.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextPOSIX_powerpc.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextPOSIX_ppc64le.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextPOSIX_s390x.cpp.o[0m
[ 34%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextPOSIX_x86.cpp.o[0m
[ 35%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextThreadMemory.cpp.o[0m
[ 35%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterInfoPOSIX_arm.cpp.o[0m
[ 35%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextWindows_x86_64.cpp.o[0m
[ 35%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterContextWindows_i386.cpp.o[0m
[ 35%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterInfoPOSIX_arm64.cpp.o[0m
[ 35%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/RegisterInfoPOSIX_ppc64le.cpp.o[0m
[ 35%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/StopInfoMachException.cpp.o[0m
[ 35%] [32mBuilding CXX object source/Plugins/Process/Utility/CMakeFiles/lldbPluginProcessUtility.dir/ThreadMemory.cpp.o[0m
In file included from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/Process/Utility/RegisterContextDarwin_arm64.cpp:70[m[K:
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/Process/Utility/RegisterInfos_arm64.h:790:35:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_register_infos_mte[m[K' defined but not used [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable]8;;[m[K]
  790 | static lldb_private::RegisterInfo [01;35m[Kg_register_infos_mte[m[K[] = {
      |                                   [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/Process/Utility/RegisterInfos_arm64.h:787:35:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_register_infos_pauth[m[K' defined but not used [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable]8;;[m[K]
  787 | static lldb_private::RegisterInfo [01;35m[Kg_register_infos_pauth[m[K[] = {
      |                                   [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[ 35%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginProcessUtility.a[0m
[ 35%] Built target lldbPluginProcessUtility
[ 35%] [32mBuilding CXX object source/Plugins/ObjectFile/PDB/CMakeFiles/lldbPluginObjectFilePDB.dir/ObjectFilePDB.cpp.o[0m
[ 36%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginObjectFilePDB.a[0m
[ 36%] Built target lldbPluginObjectFilePDB
[ 36%] [32mBuilding CXX object source/Plugins/ObjectFile/JIT/CMakeFiles/lldbPluginObjectFileJIT.dir/ObjectFileJIT.cpp.o[0m
[ 36%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginObjectFileJIT.a[0m
[ 36%] Built target lldbPluginObjectFileJIT
[ 36%] [32mBuilding CXX object source/Plugins/LanguageRuntime/Rust/CMakeFiles/lldbPluginRustLanguageRuntime.dir/RustLanguageRuntime.cpp.o[0m
[ 36%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginRustLanguageRuntime.a[0m
[ 36%] Built target lldbPluginRustLanguageRuntime
[ 37%] [32mBuilding CXX object source/Plugins/LanguageRuntime/RenderScript/RenderScriptRuntime/CMakeFiles/lldbPluginRenderScriptRuntime.dir/RenderScriptRuntime.cpp.o[0m
[ 37%] [32mBuilding CXX object source/Plugins/LanguageRuntime/RenderScript/RenderScriptRuntime/CMakeFiles/lldbPluginRenderScriptRuntime.dir/RenderScriptExpressionOpts.cpp.o[0m
[ 37%] [32mBuilding CXX object source/Plugins/LanguageRuntime/RenderScript/RenderScriptRuntime/CMakeFiles/lldbPluginRenderScriptRuntime.dir/RenderScriptx86ABIFixups.cpp.o[0m
[ 37%] [32mBuilding CXX object source/Plugins/LanguageRuntime/RenderScript/RenderScriptRuntime/CMakeFiles/lldbPluginRenderScriptRuntime.dir/RenderScriptScriptGroup.cpp.o[0m
[ 37%] [32m[1mLinking CXX static library ../../../../../lib/liblldbPluginRenderScriptRuntime.a[0m
[ 37%] Built target lldbPluginRenderScriptRuntime
[ 37%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/AppleObjCRuntime/CMakeFiles/lldbPluginAppleObjCRuntime.dir/AppleObjCRuntime.cpp.o[0m
[ 37%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/AppleObjCRuntime/CMakeFiles/lldbPluginAppleObjCRuntime.dir/AppleObjCRuntimeV1.cpp.o[0m
[ 37%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/AppleObjCRuntime/CMakeFiles/lldbPluginAppleObjCRuntime.dir/AppleObjCRuntimeV2.cpp.o[0m
[ 37%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/AppleObjCRuntime/CMakeFiles/lldbPluginAppleObjCRuntime.dir/AppleObjCTrampolineHandler.cpp.o[0m
[ 38%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/AppleObjCRuntime/CMakeFiles/lldbPluginAppleObjCRuntime.dir/AppleObjCDeclVendor.cpp.o[0m
[ 38%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/AppleObjCRuntime/CMakeFiles/lldbPluginAppleObjCRuntime.dir/AppleThreadPlanStepThroughObjCTrampoline.cpp.o[0m
[ 38%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/AppleObjCRuntime/CMakeFiles/lldbPluginAppleObjCRuntime.dir/AppleObjCClassDescriptorV2.cpp.o[0m
[ 38%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/AppleObjCRuntime/CMakeFiles/lldbPluginAppleObjCRuntime.dir/AppleObjCTypeEncodingParser.cpp.o[0m
[ 38%] [32m[1mLinking CXX static library ../../../../../lib/liblldbPluginAppleObjCRuntime.a[0m
[ 38%] Built target lldbPluginAppleObjCRuntime
[ 38%] [32mBuilding CXX object source/Plugins/LanguageRuntime/ObjC/CMakeFiles/lldbPluginObjCRuntime.dir/ObjCLanguageRuntime.cpp.o[0m
[ 39%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginObjCRuntime.a[0m
[ 39%] Built target lldbPluginObjCRuntime
[ 39%] [32mBuilding CXX object source/Plugins/LanguageRuntime/CPlusPlus/CMakeFiles/lldbPluginCPPRuntime.dir/CPPLanguageRuntime.cpp.o[0m
[ 39%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginCPPRuntime.a[0m
[ 39%] Built target lldbPluginCPPRuntime
[ 39%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/ObjCLanguage.cpp.o[0m
[ 39%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/CF.cpp.o[0m
[ 39%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/CFBasicHash.cpp.o[0m
[ 39%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/Cocoa.cpp.o[0m
[ 39%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/CoreMedia.cpp.o[0m
[ 39%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/NSArray.cpp.o[0m
[ 40%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/NSDictionary.cpp.o[0m
[ 40%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/NSError.cpp.o[0m
[ 40%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/NSException.cpp.o[0m
[ 40%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/NSIndexPath.cpp.o[0m
[ 40%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/NSSet.cpp.o[0m
[ 40%] [32mBuilding CXX object source/Plugins/Language/ObjC/CMakeFiles/lldbPluginObjCLanguage.dir/NSString.cpp.o[0m
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/Language/ObjC/NSIndexPath.cpp:[m[K In member function '[01m[Kvirtual bool NSIndexPathSyntheticFrontEnd::Update()[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/Language/ObjC/NSIndexPath.cpp:114:57:[m[K [01;35m[Kwarning: [m[K'[01m[K_length_id.lldb_private::ObjCLanguageRuntime::ClassDescriptor::iVarDescriptor::m_offset[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
  114 |             _length_id.m_offset, m_uint_star_type, true)[01;35m[K)[m[K;
      |                                                         [01;35m[K^[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/Language/ObjC/NSIndexPath.cpp:109:43:[m[K [01;35m[Kwarning: [m[K'[01m[K_indexes_id.lldb_private::ObjCLanguageRuntime::ClassDescriptor::iVarDescriptor::m_offset[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
  108 |             [01;35m[Km_backend[m[K
      |             [01;35m[K~~~~~~~~~[m[K
  109 | [01;35m[K                .GetSyntheticChildAtOffset(_indexes_id.m_offset,[m[K
      |                 [01;35m[K~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~[m[K
  110 | [01;35m[K                                           m_uint_star_type.GetPointerType(),[m[K
      |                                            [01;35m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
  111 | [01;35m[K                                           true)[m[K
      |                                            [01;35m[K~~~~~[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[ 40%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginObjCLanguage.a[0m
[ 40%] Built target lldbPluginObjCLanguage
[ 40%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/CPlusPlusNameParser.cpp.o[0m
[ 40%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/CPlusPlusLanguage.cpp.o[0m
[ 40%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/CxxStringTypes.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/GenericBitset.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/BlockPointer.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxx.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxAtomic.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/GenericOptional.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxList.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxMap.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxTuple.cpp.o[0m
[ 41%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxUnorderedMap.cpp.o[0m
[ 42%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxVariant.cpp.o[0m
[ 42%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxInitializerList.cpp.o[0m
[ 42%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxVector.cpp.o[0m
[ 42%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibCxxQueue.cpp.o[0m
[ 42%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibStdcppUniquePointer.cpp.o[0m
[ 42%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibStdcpp.cpp.o[0m
[ 42%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/LibStdcppTuple.cpp.o[0m
[ 42%] [32mBuilding CXX object source/Plugins/Language/CPlusPlus/CMakeFiles/lldbPluginCPlusPlusLanguage.dir/MSVCUndecoratedNameParser.cpp.o[0m
[ 42%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginCPlusPlusLanguage.a[0m
[ 42%] Built target lldbPluginCPlusPlusLanguage
[ 42%] [32mBuilding CXX object source/Plugins/Language/ClangCommon/CMakeFiles/lldbPluginClangCommon.dir/ClangHighlighter.cpp.o[0m
[ 43%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginClangCommon.a[0m
[ 43%] Built target lldbPluginClangCommon
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Rust/CMakeFiles/lldbPluginRustExpressionParser.dir/RustUserExpression.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Rust/CMakeFiles/lldbPluginRustExpressionParser.dir/RustLex.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Rust/CMakeFiles/lldbPluginRustExpressionParser.dir/RustParse.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Rust/CMakeFiles/lldbPluginRustExpressionParser.dir/RustFunctionCaller.cpp.o[0m
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/ExpressionParser/Rust/RustParse.cpp:[m[K In member function '[01m[Klldb_private::RustExpressionUP lldb_private::rust::Parser::Term(lldb_private::Status&)[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/ExpressionParser/Rust/RustParse.cpp:1705:8:[m[K [01;35m[Kwarning: [m[Kunused variable '[01m[Kstarts[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable]8;;[m[K]
 1705 |   bool [01;35m[Kstarts[m[K = StartsTerm();
      |        [01;35m[K^~~~~~[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[ 43%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginRustExpressionParser.a[0m
[ 43%] Built target lldbPluginRustExpressionParser
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ASTStructExtractor.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ASTResultSynthesizer.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangASTImporter.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangASTMetadata.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangASTSource.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ASTUtils.cpp.o[0m
[ 43%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangExpressionParser.cpp.o[0m
[ 44%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangDeclVendor.cpp.o[0m
[ 44%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangExternalASTSourceCallbacks.cpp.o[0m
[ 44%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangFunctionCaller.cpp.o[0m
[ 44%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangExpressionDeclMap.cpp.o[0m
[ 44%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangExpressionVariable.cpp.o[0m
[ 44%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangExpressionSourceCode.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangPersistentVariables.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangHost.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangModulesDeclVendor.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangUserExpression.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangUtil.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/ClangUtilityFunction.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/IRForTarget.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/CppModuleConfiguration.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/CxxModuleHandler.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/IRDynamicChecks.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Plugins/ExpressionParser/Clang/CMakeFiles/lldbPluginExpressionParserClang.dir/NameSearchContext.cpp.o[0m
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/ExpressionParser/Clang/IRDynamicChecks.cpp:[m[K In member function '[01m[Kvirtual bool ObjcObjectChecker::InstrumentInstruction(llvm::Instruction*)[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/ExpressionParser/Clang/IRDynamicChecks.cpp:400:18:[m[K [01;35m[Kwarning: [m[K'[01m[Kselector[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
  400 |     llvm::Value *[01;35m[Kselector[m[K;
      |                  [01;35m[K^~~~~~~~[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/ExpressionParser/Clang/IRDynamicChecks.cpp:431:62:[m[K [01;35m[Kwarning: [m[K'[01m[Ktarget_object[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
  431 |         new BitCastInst(target_object, GetI8PtrTy(), "", inst[01;35m[K)[m[K;
      |                                                              [01;35m[K^[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
In file included from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/ExpressionParser/Clang/ClangDiagnostic.h:19[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/ExpressionParser/Clang/ClangExpressionParser.cpp:53[m[K:
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Expression/DiagnosticManager.h:[m[K In member function '[01m[Kvirtual void ClangDiagnosticManagerAdapter::HandleDiagnostic(clang::DiagnosticsEngine::Level, const clang::Diagnostic&)[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Expression/DiagnosticManager.h:60:29:[m[K [01;35m[Kwarning: [m[K'[01m[Kseverity[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
   60 |       : m_message(message), [01;35m[Km_severity(severity)[m[K, m_origin(origin),
      |                             [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Plugins/ExpressionParser/Clang/ClangExpressionParser.cpp:211:38:[m[K [01;36m[Knote: [m[K'[01m[Kseverity[m[K' was declared here
  211 |     lldb_private::DiagnosticSeverity [01;36m[Kseverity[m[K;
      |                                      [01;36m[K^~~~~~~~[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[ 45%] [32m[1mLinking CXX static library ../../../../lib/liblldbPluginExpressionParserClang.a[0m
[ 45%] Built target lldbPluginExpressionParserClang
[ 45%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/CommandAlias.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/CommandHistory.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/CommandObject.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/CommandInterpreter.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/CommandReturnObject.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/CommandOptionValidators.cpp.o[0m
[ 45%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionArgParser.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupBoolean.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupArchitecture.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupPlatform.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupOutputFile.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupFormat.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupFile.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupPythonClassWithDict.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupString.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupUInt64.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupUUID.cpp.o[0m
[ 46%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupValueObjectDisplay.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValue.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueArch.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueArgs.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueArray.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueBoolean.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueEnumeration.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueChar.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueDictionary.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueFileColonLine.cpp.o[0m
[ 47%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueFileSpec.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueFileSpecList.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueFormat.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueFormatEntity.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueLanguage.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValuePathMappings.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueProperties.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueRegex.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueSInt64.cpp.o[0m
[ 48%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueString.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueUInt64.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionValueUUID.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupVariable.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/OptionGroupWatchpoint.cpp.o[0m
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Interpreter/OptionValueEnumeration.cpp:[m[K In member function '[01m[Kvirtual lldb_private::Status lldb_private::OptionValueEnumeration::SetValueFromString(llvm::StringRef, lldb_private::VarSetOperationType)[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Interpreter/OptionValueEnumeration.cpp:65:28:[m[K [01;35m[Kwarning: [m[K'[01m[K%s[m[K' directive argument is null [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat-overflow=-Wformat-overflow=]8;;[m[K]
   65 |           [01;35m[Kerror_strm.Printf(", %s",[m[K
      |           [01;35m[K~~~~~~~~~~~~~~~~~^~~~~~~~[m[K
   66 | [01;35m[K                            m_enumerations.GetCStringAtIndex(i).GetCString())[m[K;
      |                             [01;35m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[ 49%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/Options.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/Property.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Interpreter/CMakeFiles/lldbInterpreter.dir/ScriptInterpreter.cpp.o[0m
In file included from [01m[K/nix/store/l4dvshb0bw0ipyx17f6rknzk83mdx81y-gcc-11.3.0/include/c++/11.3.0/cstring:42[m[K,
                 from [01m[K/nix/store/86rj3crm317n2yl9qkjwy3hg5j7nlg2h-llvm-14.0.6-dev/include/llvm/ADT/StringRef.h:19[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Utility/ConstString.h:13[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Utility/FileSpec.h:15[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Core/FileSpecList.h:13[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Interpreter/CommandCompletions.h:14[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Interpreter/CommandObject.h:18[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Commands/CommandObjectApropos.h:13[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Interpreter/CommandInterpreter.cpp:15[m[K:
In function '[01m[Kconst void* memchr(const void*, int, size_t)[m[K',
    inlined from '[01m[Ksize_t llvm::StringRef::find(char, size_t) const[m[K' at [01m[K/nix/store/86rj3crm317n2yl9qkjwy3hg5j7nlg2h-llvm-14.0.6-dev/include/llvm/ADT/StringRef.h:319:37[m[K,
    inlined from '[01m[Klldb_private::CommandInterpreter::OutputHelpText(lldb_private::Stream&, llvm::StringRef, llvm::StringRef, llvm::StringRef, uint32_t)::<lambda(llvm::StringRef)>[m[K' at [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Interpreter/CommandInterpreter.cpp:2817:24[m[K,
    inlined from '[01m[Kvoid lldb_private::CommandInterpreter::OutputHelpText(lldb_private::Stream&, llvm::StringRef, llvm::StringRef, llvm::StringRef, uint32_t)[m[K' at [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Interpreter/CommandInterpreter.cpp:2823:47[m[K:
[01m[K/nix/store/rffag931pvbdiabwwa539wnwg1piqpx0-glibc-2.35-163-dev/include/string.h:102:27:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid* __builtin_memchr(const void*, int, long unsigned int)[m[K' specified bound 18446744073709551615 exceeds maximum object size 9223372036854775807 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overread-Wstringop-overread]8;;[m[K]
  102 |   return [01;35m[K__builtin_memchr (__s, __c, __n)[m[K;
      |          [01;35m[K~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~[m[K
In file included from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Utility/ConstString.h:13[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Utility/FileSpec.h:15[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Core/FileSpecList.h:13[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Interpreter/CommandCompletions.h:14[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/include/lldb/Interpreter/CommandObject.h:18[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Commands/CommandObjectApropos.h:13[m[K,
                 from [01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Interpreter/CommandInterpreter.cpp:15[m[K:
[01m[K/nix/store/86rj3crm317n2yl9qkjwy3hg5j7nlg2h-llvm-14.0.6-dev/include/llvm/ADT/StringRef.h:[m[K In member function '[01m[Kvoid lldb_private::CommandInterpreter::OutputHelpText(lldb_private::Stream&, llvm::StringRef, llvm::StringRef, llvm::StringRef, uint32_t)[m[K':
[01m[K/nix/store/86rj3crm317n2yl9qkjwy3hg5j7nlg2h-llvm-14.0.6-dev/include/llvm/ADT/StringRef.h:613:24:[m[K [01;36m[Knote: [m[Ksource object allocated here
  613 |       return StringRef([01;36m[KData[m[K + Start, std::min(N, Length - Start));
      |                        [01;36m[K^~~~[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[ 49%] [32m[1mLinking CXX static library ../../lib/liblldbInterpreter.a[0m
[ 49%] Built target lldbInterpreter
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/DiagnosticManager.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/DWARFExpression.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/Expression.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/ExpressionVariable.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/FunctionCaller.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/IRExecutionUnit.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/IRInterpreter.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/IRMemoryMap.cpp.o[0m
[ 49%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/LLVMUserExpression.cpp.o[0m
[ 50%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/Materializer.cpp.o[0m
[ 50%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/REPL.cpp.o[0m
[ 50%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/UserExpression.cpp.o[0m
[ 50%] [32mBuilding CXX object source/Expression/CMakeFiles/lldbExpression.dir/UtilityFunction.cpp.o[0m
[ 50%] [32m[1mLinking CXX static library ../../lib/liblldbExpression.a[0m
[ 50%] Built target lldbExpression
[ 50%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/CXXFunctionPointer.cpp.o[0m
[ 50%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/DataVisualization.cpp.o[0m
[ 50%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/DumpValueObjectOptions.cpp.o[0m
[ 50%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/FormatCache.cpp.o[0m
[ 50%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/FormatClasses.cpp.o[0m
[ 50%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/FormatManager.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/FormattersHelpers.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/LanguageCategory.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/StringPrinter.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/TypeCategory.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/TypeCategoryMap.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/TypeFormat.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/TypeSummary.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/TypeSynthetic.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/ValueObjectPrinter.cpp.o[0m
[ 51%] [32mBuilding CXX object source/DataFormatters/CMakeFiles/lldbDataFormatters.dir/VectorType.cpp.o[0m
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/DataFormatters/StringPrinter.cpp:[m[K In function '[01m[KDecodedCharBuffer GetPrintableImpl(uint8_t*, uint8_t*, uint8_t*&, lldb_private::formatters::StringPrinter::EscapeStyle) [with lldb_private::formatters::StringPrinter::StringElementType type = lldb_private::formatters::StringPrinter::StringElementType::ASCII][m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/DataFormatters/StringPrinter.cpp:165:28:[m[K [01;35m[Kwarning: [m[K'[01m[Kescaped_len[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
  165 |   return {data, escaped_len[01;35m[K}[m[K;
      |                            [01;35m[K^[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/DataFormatters/StringPrinter.cpp:[m[K In static member function '[01m[Kstatic _Res std::_Function_handler<_Res(_ArgTypes ...), _Functor>::_M_invoke(const std::_Any_data&, _ArgTypes&& ...) [with _Res = DecodedCharBuffer; _Functor = GetDefaultEscapingHelper(GetPrintableElementType, lldb_private::formatters::StringPrinter::EscapeStyle)::<lambda(uint8_t*, uint8_t*, uint8_t*&)>; _ArgTypes = {unsigned char*, unsigned char*, unsigned char*&}][m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/DataFormatters/StringPrinter.cpp:212:28:[m[K [01;35m[Kwarning: [m[K'[01m[Kescaped_len[m[K' may be used uninitialized in this function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
  212 |   return {data, escaped_len[01;35m[K}[m[K;
      |                            [01;35m[K^[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/DataFormatters/StringPrinter.cpp:198:12:[m[K [01;36m[Knote: [m[K'[01m[Kescaped_len[m[K' was declared here
  198 |   unsigned [01;36m[Kescaped_len[m[K;
      |            [01;36m[K^~~~~~~~~~~[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[ 52%] [32m[1mLinking CXX static library ../../lib/liblldbDataFormatters.a[0m
[ 52%] Built target lldbDataFormatters
[ 52%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Address.cpp.o[0m
[ 52%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/AddressResolver.cpp.o[0m
[ 52%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/AddressRange.cpp.o[0m
[ 52%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Communication.cpp.o[0m
[ 52%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Declaration.cpp.o[0m
[ 52%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/DataFileCache.cpp.o[0m
[ 52%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/DumpDataExtractor.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/DumpRegisterValue.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Disassembler.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Debugger.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/AddressResolverFileLine.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/DynamicLoader.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/FileLineResolver.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/FileSpecList.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/FormatEntity.cpp.o[0m
[ 53%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/EmulateInstruction.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/IOHandler.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Highlighter.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/IOHandlerCursesGUI.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Module.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Mangled.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ModuleList.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ModuleChild.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Opcode.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/PluginManager.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/RichManglingContext.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Progress.cpp.o[0m
[ 54%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Section.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/SearchFilter.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/SourceManager.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/StreamAsynchronousIO.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/SourceLocationSpec.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/StreamFile.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/UserSettingsController.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/Value.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObject.cpp.o[0m
[ 55%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectCast.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectChild.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectConstResult.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectConstResultCast.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectConstResultChild.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectConstResultImpl.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectDynamicValue.cpp.o[0m
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/Mangled.cpp:[m[K In static member function '[01m[Kstatic lldb_private::Mangled::ManglingScheme lldb_private::Mangled::GetManglingScheme(llvm::StringRef)[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/Mangled.cpp:54:15:[m[K [01;31m[Kerror: [m[K'[01m[KisRustLegacyMangling[m[K' is not a member of '[01m[Kllvm[m[K'
   54 |     if (llvm::[01;31m[KisRustLegacyMangling[m[K(name.data(), name.size()))
      |               [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/Mangled.cpp:[m[K In function '[01m[Kchar* GetRustLegacyDemangledStr(const char*)[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/Mangled.cpp:175:32:[m[K [01;31m[Kerror: [m[K'[01m[KrustLegacyDemangle[m[K' is not a member of '[01m[Kllvm[m[K'; did you mean '[01m[KrustDemangle[m[K'?
  175 |   char *demangled_cstr = llvm::[01;31m[KrustLegacyDemangle[m[K(M, nullptr, nullptr, nullptr);
      |                                [01;31m[K^~~~~~~~~~~~~~~~~~[m[K
      |                                [32m[KrustDemangle[m[K
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectList.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectMemory.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectRegister.cpp.o[0m
[ 56%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectUpdater.cpp.o[0m
[ 57%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectSyntheticFilter.cpp.o[0m
[ 57%] [32mBuilding CXX object source/Core/CMakeFiles/lldbCore.dir/ValueObjectVariable.cpp.o[0m
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/RichManglingContext.cpp:[m[K In member function '[01m[Kllvm::StringRef lldb_private::RichManglingContext::ParseFunctionBaseName()[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/RichManglingContext.cpp:129:1:[m[K [01;35m[Kwarning: [m[Kcontrol reaches end of non-void function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wreturn-type-Wreturn-type]8;;[m[K]
  129 | [01;35m[K}[m[K
      | [01;35m[K^[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/RichManglingContext.cpp:[m[K In member function '[01m[Kllvm::StringRef lldb_private::RichManglingContext::ParseFunctionDeclContextName()[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/RichManglingContext.cpp:145:1:[m[K [01;35m[Kwarning: [m[Kcontrol reaches end of non-void function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wreturn-type-Wreturn-type]8;;[m[K]
  145 | [01;35m[K}[m[K
      | [01;35m[K^[m[K
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/RichManglingContext.cpp:[m[K In member function '[01m[Kllvm::StringRef lldb_private::RichManglingContext::ParseFullName()[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/RichManglingContext.cpp:162:1:[m[K [01;35m[Kwarning: [m[Kcontrol reaches end of non-void function [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wreturn-type-Wreturn-type]8;;[m[K]
  162 | [01;35m[K}[m[K
      | [01;35m[K^[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
make[2]: *** [source/Core/CMakeFiles/lldbCore.dir/build.make:342: source/Core/CMakeFiles/lldbCore.dir/Mangled.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/Debugger.cpp:[m[K In member function '[01m[Klldb_private::Status lldb_private::Debugger::SetInputString(const char*)[m[K':
[01m[K/build/lldb-vadimcn-src-14.0.6/lldb/source/Core/Debugger.cpp:868:8:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kssize_t write(int, const void*, size_t)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result]8;;[m[K]
  868 |   [01;35m[Kwrite(fds[WRITE], data, size)[m[K;
      |   [01;35m[K~~~~~^~~~~~~~~~~~~~~~~~~~~~~~[m[K
At global scope:
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-vla-extension[m[K' may have been intended to silence earlier diagnostics
[01m[Kcc1plus:[m[K [01;36m[Knote: [m[Kunrecognized command-line option '[01m[K-Wno-deprecated-register[m[K' may have been intended to silence earlier diagnostics
make[1]: *** [CMakeFiles/Makefile2:3289: source/Core/CMakeFiles/lldbCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
</pre>
