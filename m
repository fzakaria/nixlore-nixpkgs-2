From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xgboost 2.0.0 fails on darwin
Date: Thu, 28 Sep 2023 02:17:32 +0000
Message-ID: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xgboost fails on darwin since the update to 2.0.0. See https://github.com/NixOS/nixpkgs/pull/255061

### Steps To Reproduce

Steps to reproduce the behavior:
1. On an M1 Mac, run: export NIXPKGS_ALLOW_BROKEN=1
2. nix build -f default.nix xgboost

### Build log
```
...
-- backtrace facility detected in default set of libraries
-- Found Backtrace: /nix/store/xq8s0kxa8awzg9xhkkblbqa0bcl6gky8-libSystem-11.0.0/include
-- /tmp/nix-build-xgboost-2.0.0.drv-0/source/dmlc-core/cmake/build_config.h.in -> include/dmlc/build_config.h
-- Performing Test SUPPORT_MSSE2
-- Performing Test SUPPORT_MSSE2 - Success
Error: Could not run sw_vers:
No such file or directory
Error: Could not run sw_vers:
No such file or directory
Error: Could not run sw_vers:
No such file or directory
-- /tmp/nix-build-xgboost-2.0.0.drv-0/source/dmlc-core/test/unittest/build_config.h.in -> /tmp/nix-build-xgboost-2.0.0.drv-0/source/dmlc-core/test/unittest/build_config.h
-- Found GTest: /nix/store/zpww7sl38rg0amhmkhzzq57py7qq7bll-gtest-1.12.1-dev/lib/cmake/GTest/GTestConfig.cmake (found version "1.12.1")
-- Configuring done (6.2s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /tmp/nix-build-xgboost-2.0.0.drv-0/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 SHELL=/nix/store/zqx1fik7mcyg1037s015kfbw2zq0qhqn-bash-5.2-p15/bin/bash
[  1%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/io.cc.o
[  1%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/config.cc.o
[  1%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/data.cc.o
[  2%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/io/line_split.cc.o
[  2%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/io/input_split_base.cc.o
[  3%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/io/indexed_recordio_split.cc.o
[  3%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/io/recordio_split.cc.o
[  3%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/recordio.cc.o
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
[  4%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/io/filesys.cc.o
[  4%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/io/local_filesys.cc.o
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-msse2' [-Wunused-command-line-argument]
[  5%] Linking CXX static library libdmlc.a
[  5%] Built target dmlc
[  5%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_json.cc.o
[  5%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_any.cc.o
[  6%] Building CXX object src/CMakeFiles/objxgboost.dir/c_api/c_api.cc.o
[  7%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_inputsplit.cc.o
[  7%] Building CXX object src/CMakeFiles/objxgboost.dir/c_api/c_api_error.cc.o
[  7%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_array_view.cc.o
[  8%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_config.cc.o
[  8%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_env.cc.o
[  9%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_lockfree.cc.o
[ 10%] Building CXX object src/CMakeFiles/objxgboost.dir/collective/communicator.cc.o
In file included from /tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/c_api.cc:29:
In file included from /tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/../data/simple_dmatrix.h:16:
In file included from /tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/../data/gradient_index.h:19:
/tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/../data/../common/ref_resource_view.h:79:32: error: member reference base type 'Span' is not a structure or union
    return Span{data(), size()}.size_bytes();
           ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
[ 10%] Building CXX object src/CMakeFiles/objxgboost.dir/collective/in_memory_communicator.cc.o
[ 11%] Building CXX object src/CMakeFiles/objxgboost.dir/collective/in_memory_handler.cc.o
In file included from /tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/c_api.cc:6:
In file included from /nix/store/8r1v2mbnfri07zvblalna9xgdfnc763i-libcxx-11.1.0-dev/include/c++/v1/algorithm:643:
/nix/store/8r1v2mbnfri07zvblalna9xgdfnc763i-libcxx-11.1.0-dev/include/c++/v1/memory:3455:7: error: exception specification of overriding function is more lax than base version
class __shared_ptr_emplace
      ^
/nix/store/8r1v2mbnfri07zvblalna9xgdfnc763i-libcxx-11.1.0-dev/include/c++/v1/memory:4291:26: note: in instantiation of template class 'std::__1::__shared_ptr_emplace<xgboost::common::MmapResource, std::__1::allocator<xgboost::common::MmapResource>>' requested here
    ::new(__hold2.get()) _CntrlBlk(__a2, _VSTD::forward<_Args>(__args)...);
                         ^
/tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/../common/io.h:387:40: note: in instantiation of function template specialization 'std::__1::make_shared<xgboost::common::MmapResource, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, unsigned long &, unsigned long &>' requested here
      : AlignedResourceReadStream{std::make_shared<MmapResource>(path, offset, length)} {}
                                       ^
/nix/store/8r1v2mbnfri07zvblalna9xgdfnc763i-libcxx-11.1.0-dev/include/c++/v1/memory:3364:13: note: overridden virtual function is here
    virtual ~__shared_weak_count();
            ^
[ 11%] Building CXX object src/CMakeFiles/objxgboost.dir/collective/socket.cc.o
2 errors generated.
make[2]: *** [src/CMakeFiles/objxgboost.dir/build.make:76: src/CMakeFiles/objxgboost.dir/c_api/c_api.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 11%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_logging.cc.o
[ 12%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_main.cc.o
[ 12%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_optional.cc.o
[ 13%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_param.cc.o
[ 13%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_parquet_parser.cc.o
[ 14%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_parser.cc.o
[ 14%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_serializer.cc.o
make[1]: *** [CMakeFiles/Makefile2:1110: src/CMakeFiles/objxgboost.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 14%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_tempdir.cc.o
[ 15%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_thread_group.cc.o
[ 15%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_threaditer.cc.o
[ 16%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_threaditer_exc_handling.cc.o
[ 16%] Linking CXX executable dmlc_unit_tests
[ 16%] Built target dmlc_unit_tests
make: *** [Makefile:166: all] Error 2
```
### Additional context

I noticed this on an M1 macbook, and I'm not sure it the same is true on intel macbooks. In the recent PR, all darwin builds are flagged as broken.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257752
