From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Tue, 10 Aug 2021 05:36:16 +0000
Message-ID: <133217.c895742807@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-895742807
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running the build on darwin and it fails with the following
```
❯ nix log /nix/store/1zpa0vj4xwhd33h5rqdgkd8nkh5iawap-libcxx-13.0.0-rc1.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/b6wzns2zx2jzgdg62752nk58gvjvba18-source
source root is source/libcxx
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/jrxfq5l2fxs17rhx8w2glh6r8g9bw7jc-gnu-install-dirs.patch
patching file CMakeLists.txt
patching file cmake/Modules/HandleLibCXXABI.cmake
patching file src/CMakeLists.txt
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EX
-- The CXX compiler identification is Clang 7.1.0
-- The C compiler identification is Clang 7.1.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/jx31ah14p6pf488i7wwd88y2izmxi0wj-clang-wrapper-7.1.0/bin/cla
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/jx31ah14p6pf488i7wwd88y2izmxi0wj-clang-wrapper-7.1.0/bin/clang
-- Detecting C compile features
-- Detecting C compile features - done
-- Configuring for standalone build.
-- Linker detection: ld64
-- Found Python3: /nix/store/ad19ya4siaxhz63w0m8xh97067iahks0-python3-3.9.6/bin/python3.9 (found version "
...skipping...
/tmp/nix-build-libcxx-13.0.0-rc1.drv-0/source/libcxx/src/support/runtime/exception_pointer_unimplemented.i
#  warning exception_ptr not yet implemented
   ^
/tmp/nix-build-libcxx-13.0.0-rc1.drv-0/source/libcxx/src/support/runtime/exception_pointer_unimplemented.i
#  warning exception_ptr not yet implemented
   ^
/tmp/nix-build-libcxx-13.0.0-rc1.drv-0/source/libcxx/src/support/runtime/exception_pointer_unimplemented.i
#  warning exception_ptr not yet implemented
   ^
7 warnings generated.
[ 83%] Building CXX object src/CMakeFiles/cxx_static.dir/functional.cpp.o
[ 83%] Building CXX object src/CMakeFiles/cxx_static.dir/future.cpp.o
[ 83%] Building CXX object src/CMakeFiles/cxx_static.dir/hash.cpp.o
[ 83%] Building CXX object src/CMakeFiles/cxx_static.dir/memory.cpp.o
[ 84%] Building CXX object src/CMakeFiles/cxx_static.dir/mutex.cpp.o
[ 84%] Building CXX object src/CMakeFiles/cxx_static.dir/mutex_destructor.cpp.o
[ 84%] Building CXX object src/CMakeFiles/cxx_static.dir/new.cpp.o
[ 84%] Building CXX object src/CMakeFiles/cxx_static.dir/optional.cpp.o
In file included from /tmp/nix-build-libcxx-13.0.0-rc1.drv-0/source/libcxx/src/optional.cpp:9:
/tmp/nix-build-libcxx-13.0.0-rc1.drv-0/source/libcxx/build/include/c++/v1/optional:224:5: error: destructo
    _LIBCPP_CONSTEXPR_AFTER_CXX17 ~__optional_destruct_base()
    ^
/tmp/nix-build-libcxx-13.0.0-rc1.drv-0/source/libcxx/build/include/c++/v1/__config:1054:41: note: expanded
#  define _LIBCPP_CONSTEXPR_AFTER_CXX17 constexpr
                                        ^
1 error generated.
make[2]: *** [src/CMakeFiles/cxx_static.dir/build.make:303: src/CMakeFiles/cxx_static.dir/optional.cpp.o]
make[1]: *** [CMakeFiles/Makefile2:431: src/CMakeFiles/cxx_static.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```

how do you feel about staying on 12 ?
