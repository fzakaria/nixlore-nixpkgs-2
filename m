From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 0.15.0 -> 0.17.0
Date: Sun, 13 Nov 2022 23:34:45 +0000
Message-ID: <182883.c1312853297@nixpkgs.nixlore.dev>
In-Reply-To: <182883@nixpkgs.nixlore.dev>
References: <182883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182883#issuecomment-1312853297
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update to libhwy 1.0.2 but it fails to build on armv7l:
```
FAILED: CMakeFiles/hwy_contrib.dir/hwy/contrib/sort/vqsort_128a.cc.o 
/nix/store/yrjxdsvrb426l4g9hqj0jfmwwwz08dsi-gcc-wrapper-11.3.0/bin/g++ -DHWY_STATIC_DEFINE -I/build/source -O3 -DNDEBUG -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wno-builtin-macro-redefined -D__DATE__=\"redacted\" -D__TIMESTAMP__=\"redacted\" -D__TIME__=\"redacted\" -fmerge-all-constants -Wall -Wextra -Wconversion -Wsign-conversion -Wvla -Wnon-virtual-dtor -fmath-errno -fno-exceptions -MD -MT CMakeFiles/hwy_contrib.dir/hwy/contrib/sort/vqsort_128a.cc.o -MF CMakeFiles/hwy_contrib.dir/hwy/contrib/sort/vqsort_128a.cc.o.d -o CMakeFiles/hwy_contrib.dir/hwy/contrib/sort/vqsort_128a.cc.o -c /build/source/hwy/contrib/sort/vqsort_128a.cc
In file included from /build/source/hwy/ops/arm_neon-inl.h:33,
                 from /build/source/hwy/highway.h:358,
                 from /build/source/hwy/contrib/sort/shared-inl.h:103,
                 from /build/source/hwy/contrib/sort/traits128-inl.h:27,
                 from /build/source/hwy/contrib/sort/vqsort_128a.cc:23,
                 from /build/source/hwy/foreach_target.h:81,
                 from /build/source/hwy/contrib/sort/vqsort_128a.cc:20:
/nix/store/p3yqxgdqif9rws6fqsqr9bl2vi1rdnyw-gcc-11.3.0/lib/gcc/armv7l-unknown-linux-gnueabihf/11.3.0/include/arm_neon.h: In function 'void hwy::N_NEON::StoreU(hwy::N_NEON::Vec128<long long unsigned int, 2>, hwy::N_NEON::Full128<long long unsigned int>, uint64_t*)':
/nix/store/p3yqxgdqif9rws6fqsqr9bl2vi1rdnyw-gcc-11.3.0/lib/gcc/armv7l-unknown-linux-gnueabihf/11.3.0/include/arm_neon.h:11002:1: error: inlining failed in call to 'always_inline' 'void vst1q_u64(uint64_t*, uint64x2_t)': target specific option mismatch
```
This is an upstream bug, but there hasn't been a patch or workaround except to enable NEON support: https://github.com/google/highway/issues/834. libjxl looks to have a similar issue as well: https://github.com/libjxl/libjxl/issues/1748
