From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgboost 2.0.0 fails on darwin
Date: Wed, 18 Oct 2023 02:11:49 +0000
Message-ID: <257752.c1767499928@nixpkgs.nixlore.dev>
In-Reply-To: <257752@nixpkgs.nixlore.dev>
References: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752#issuecomment-1767499928
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about the ld messages, but I failed to copy the actual error earlier. Here it is:
```
...
[ 61%] Built target runxgboost
[ 61%] Building CXX object CMakeFiles/testxgboost.dir/tests/cpp/common/test_monitor.cc.o
In file included from /tmp/nix-build-xgboost-2.0.0.drv-0/source/tests/cpp/common/test_io.cc:4:
In file included from /nix/store/zpww7sl38rg0amhmkhzzq57py7qq7bll-gtest-1.12.1-dev/include/gtest/gtest.h:54:
/nix/store/8r1v2mbnfri07zvblalna9xgdfnc763i-libcxx-11.1.0-dev/include/c++/v1/memory:3455:7: error: exception specification of overriding function is more lax than base version
class __shared_ptr_emplace
      ^
/nix/store/8r1v2mbnfri07zvblalna9xgdfnc763i-libcxx-11.1.0-dev/include/c++/v1/memory:4291:26: note: in instantiation of template class 'std::__1::__shared_ptr_emplace<xgboost::common::MmapResource, std::__1::allocator<xgboost::common::MmapResource>>' requested here
    ::new(__hold2.get()) _CntrlBlk(__a2, _VSTD::forward<_Args>(__args)...);
                         ^
/tmp/nix-build-xgboost-2.0.0.drv-0/source/tests/cpp/common/test_io.cc:151:26: note: in instantiation of function template specialization 'std::__1::make_shared<xgboost::common::MmapResource, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, int, unsigned long>' requested here
    auto resource = std::make_shared<MmapResource>(path, 0, sizeof(double));
                         ^
/nix/store/8r1v2mbnfri07zvblalna9xgdfnc763i-libcxx-11.1.0-dev/include/c++/v1/memory:3364:13: note: overridden virtual function is here
    virtual ~__shared_weak_count();
            ^
1 error generated.
make[2]: *** [CMakeFiles/testxgboost.dir/build.make:286: CMakeFiles/testxgboost.dir/tests/cpp/common/test_io.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 62%] Linking CXX shared library /tmp/nix-build-xgboost-2.0.0.drv-0/source/lib/libxgboost.dylib
...
```
