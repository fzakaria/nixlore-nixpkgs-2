From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Tue, 21 Feb 2023 20:13:14 +0000
Message-ID: <216991.c1439036755@nixpkgs.nixlore.dev>
In-Reply-To: <216991@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#issuecomment-1439036755
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi i applied the patch from https://github.com/oneapi-src/oneTBB/pull/866 but the build of tbb_2021_8 still fails.
```
tbb> [ 65%] Building CXX object test/CMakeFiles/conformance_tick_count.dir/conformance/conformance_tick_count.cpp.o
tbb> In file included from /nix/store/0spl4agq94fairydh94xjmsm47zfk684-gcc-12.2.0/include/c++/12.2.0/atomic:41,
tbb>                  from /build/source/test/common/doctest.h:2990,
tbb>                  from /build/source/test/common/test.h:32,
tbb>                  from /build/source/test/tbb/test_concurrent_monitor.cpp:26:
tbb> In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
tbb>     inlined from 'void std::atomic<bool>::store(bool, std::memory_order)' at /nix/store/0spl4agq94fairydh94xjmsm47zfk684-gcc-12.2.0/include/c++/12.2.0/atomic:104:20,
tbb>     inlined from 'void tbb::detail::r1::concurrent_monitor_base<Context>::abort_all_relaxed() [with Context = long unsigned int]' at /build/source/test/tbb/../../src/tbb/concurrent_monitor.h:430:53:
tbb> /nix/store/0spl4agq94fairydh94xjmsm47zfk684-gcc-12.2.0/include/c++/12.2.0/bits/atomic_base.h:464:25: error: 'void __atomic_store_1(volatile void*, unsigned char, int)' writing 1 byte into a region of size 0 overflows the destination [-Werror=stringop-overflow=]
tbb>   464 |         __atomic_store_n(&_M_i, __i, int(__m));
tbb>       |         ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
tbb> compilation terminated due to -Wfatal-errors.
tbb> cc1plus: all warnings being treated as errors
tbb> make[2]: *** [test/CMakeFiles/test_concurrent_monitor.dir/build.make:76: test/CMakeFiles/test_concurrent_monitor.dir/tbb/test_concurrent_monitor.cpp.o] Error 1
tbb> make[1]: *** [CMakeFiles/Makefile2:2234: test/CMakeFiles/test_concurrent_monitor.dir/all] Error 2
```
The error look similar to https://github.com/oneapi-src/oneTBB/issues/843. I try the fix.
