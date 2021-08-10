From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Tue, 10 Aug 2021 08:52:11 +0000
Message-ID: <133217.c895851409@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-895851409
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the same failure
```
error: builder for '/nix/store/1zpa0vj4xwhd33h5rqdgkd8nkh5iawap-libcxx-13.0.0-rc1.drv' failed with exit code 2;
       last 10 log lines:
       > /tmp/nix-build-libcxx-13.0.0-rc1.drv-0/source/libcxx/build/include/c++/v1/optional:224:5: error: destructor cannot be marked constexpr
       >     _LIBCPP_CONSTEXPR_AFTER_CXX17 ~__optional_destruct_base()
       >     ^
       > /tmp/nix-build-libcxx-13.0.0-rc1.drv-0/source/libcxx/build/include/c++/v1/__config:1054:41: note: expanded from macro '_LIBCPP_CONSTEXPR_AFTER_CXX17'
       > #  define _LIBCPP_CONSTEXPR_AFTER_CXX17 constexpr
       >                                         ^
       > 1 error generated.
       > make[2]: *** [src/CMakeFiles/cxx_static.dir/build.make:303: src/CMakeFiles/cxx_static.dir/optional.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:431: src/CMakeFiles/cxx_static.dir/all] Error 2
       > make: *** [Makefile:149: all] Error 2
       For full logs, run 'nix log /nix/store/1zpa0vj4xwhd33h5rqdgkd8nkh5iawap-libcxx-13.0.0-rc1.drv'.
error: 1 dependencies of derivation '/nix/store/pj1zg0wfyys1p1wfillzdzf3ayjpss4r-libcxxabi-13.0.0-rc1.drv' failed to build
```

I'm not sure why it's trying to biuld that.
The build is trying to continue after that, I wonder why that libcxx-13 is being built.
