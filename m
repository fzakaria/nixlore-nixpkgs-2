From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Tue, 24 Jan 2023 16:11:13 +0000
Message-ID: <209536.c1402205480@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1402205480
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages are broken on aarch64-linux:
```
$ nix-build . --no-out-link -Q --keep-going -A pkgs.llvmPackages_15
<............>
error: builder for '/nix/store/srialkfabsbadx7lbr5wvagks3lzmn2v-libcxxabi-15.0.6.drv' failed with exit code 2;
       last 10 log lines:
       > make[1]: *** [CMakeFiles/Makefile2:326: libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > In file included from /build/libcxxabi-src-15.0.6/libcxxabi/src/cxa_demangle.cpp:13:
       > /build/libcxxabi-src-15.0.6/libcxxabi/src/demangle/ItaniumDemangle.h:136:10: warning: 'size_t {anonymous}::itanium_demangle::PODSmallVector<T, N>::size() const [with T = {anonymous}::itanium_demangle::Node*; long unsigned int N = 8]' used but never defined
       >   136 |   size_t size() const { return static_cast<size_t>(Last - First); }
       >       |          ^~~~
       > /build/libcxxabi-src-15.0.6/libcxxabi/src/demangle/ItaniumDemangle.h:136:10: warning: 'size_t {anonymous}::itanium_demangle::PODSmallVector<T, N>::size() const [with T = {anonymous}::itanium_demangle::PODSmallVector<{anonymous}::itanium_demangle::Node*, 8>*; long unsigned int N = 4]' used but never defined
       > make[2]: *** [libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/build.make:104: libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/cxa_demangle.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:379: libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/srialkfabsbadx7lbr5wvagks3lzmn2v-libcxxabi-15.0.6.drv'.
error: 1 dependencies of derivation '/nix/store/qnj166gjxv77zb7w27n8if0azz8xyvwy-libcxx-15.0.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/wvg8facy98jdh8kgl2l9sc5x8b1wksa9-clang-wrapper-15.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2wlpmm8qaky41i3cb5ks50qf6af9zcv0-stdenv-linux.drv' failed to build
error: 2 dependencies of derivation '/nix/store/sc2lkllj5d83zianvx2k7ijka8ql4a66-clang-wrapper-15.0.6.drv' failed to build
error: build of '/nix/store/2wlpmm8qaky41i3cb5ks50qf6af9zcv0-stdenv-linux.drv', '/nix/store/qnj166gjxv77zb7w27n8if0azz8xyvwy-libcxx-15.0.6.drv', '/nix/store/sc2lkllj5d83zianvx2k7ijka8ql4a66-clang-wrapper-15.0.6.drv', '/nix/store/srialkfabsbadx7lbr5wvagks3lzmn2v-libcxxabi-15.0.6.drv', '/nix/store/wvg8facy98jdh8kgl2l9sc5x8b1wksa9-clang-wrapper-15.0.6.drv' failed
```
```
$ nix log /nix/store/srialkfabsbadx7lbr5wvagks3lzmn2v-libcxxabi-15.0.6.drv
<............>
[ 77%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_personality.cpp.o
[ 77%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_thread_atexit.cpp.o
[ 87%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/fallback_malloc.cpp.o
[ 87%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/abort_message.cpp.o
[ 87%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/private_typeinfo.cpp.o
[ 87%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/cxa_exception.cpp.o
[ 90%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/stdlib_new_delete.cpp.o
[ 95%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/cxa_thread_atexit.cpp.o
[ 95%] Building CXX object libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/cxa_personality.cpp.o
In file included from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/__type_traits/is_referenceable.h:14,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/__type_traits/add_lvalue_reference.h:13,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/__functional/invoke.h:14,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/type_traits:421,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/exception:85,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/new:94,
                 from /build/libcxxabi-src-15.0.6/libcxxabi/src/cxa_aux_runtime.cpp:13:
/nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/__type_traits/is_same.h:22:53: error: there are no arguments to '__is_same' that depend on a template parameter, so a declaration of '__is_same' must be available [-fpermissive]
   22 | struct _LIBCPP_TEMPLATE_VIS is_same : _BoolConstant<__is_same(_Tp, _Up)> { };
      |                                                     ^~~~~~~~~
In file included from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/__type_traits/is_referenceable.h:14,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/__type_traits/add_lvalue_reference.h:13,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/__functional/invoke.h:14,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/type_traits:421,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/exception:85,
                 from /nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/new:94,
                 from /build/libcxxabi-src-15.0.6/libcxxabi/src/cxa_aux_runtime.cpp:13:
/nix/store/2rjrd2a2y5jdni88x1h44qca1f5rbwlh-libcxx-headers-15.0.6/include/c++/v1/__type_traits/is_same.h:22:53: error: there are no arguments to '__is_same' that depend on a template parameter, so a declaration of '__is_same' must be available [-fpermissive]
   22 | struct _LIBCPP_TEMPLATE_VIS is_same : _BoolConstant<__is_same(_Tp, _Up)> { };
      |    
<............>
```
