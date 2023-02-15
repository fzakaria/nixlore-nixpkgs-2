From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Meshroom
Date: Wed, 15 Feb 2023 20:17:40 +0000
Message-ID: <216403.c1431974295@nixpkgs.nixlore.dev>
In-Reply-To: <216403@nixpkgs.nixlore.dev>
References: <216403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216403#issuecomment-1431974295
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most of the broken packages probably boil down to the failed build of `tbb_2021_8`

it also leads meshroom to fail

```
error: builder for '/nix/store/jx0yhzs4ff1kdbfk5nblphrw60z8fsb6-tbb-2021.8.0.drv' failed with exit code 2;
last 10 log lines:
> cc1plus: all warnings being treated as errors
> make[2]: *** [test/CMakeFiles/test_concurrent_lru_cache.dir/build.make:76: test/CMakeFiles/test_concurrent_lru_cache.dir/tbb/test_concurrent_lru_cache.cpp.o] Error 1
> make[1]: *** [CMakeFiles/Makefile2:700: test/CMakeFiles/test_concurrent_lru_cache.dir/all] Error 2
> [ 22%] Linking CXX executable ../gnu_12.2_cxx11_64_release/test_dynamic_link
> [ 22%] Built target test_dynamic_link
> [ 23%] Linking CXX executable ../gnu_12.2_cxx11_64_release/test_malloc_overload
> [ 24%] Linking CXX executable ../gnu_12.2_cxx11_64_release/test_malloc_pools
> [ 24%] Built target test_malloc_overload
> [ 24%] Built target test_malloc_pools
> make: *** [Makefile:166: all] Error 2
For full logs, run 'nix log /nix/store/jx0yhzs4ff1kdbfk5nblphrw60z8fsb6-tbb-2021.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/0qw3pbxsrhf4pgcypi6dvq8b6gazgb6p-cctag-1.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hp187ny2qvd6ng37ab96vknmi82qnb69-alice-vision-unstable-2023-02-07.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2a30p63sgs9zibaf14qyb3sxkw3hapnz-qtalicevision-unstable-2023-01-18.drv' failed to build
error: 2 dependencies of derivation '/nix/store/n3ay3v5bp3ia3yxpnqxblvqfzq7b61pd-meshroom-unstable-2023-02-09.drv' failed to build
```

here you get the full log, with color: `curl https://termbin.com/d4nh`

i'm also debugging the blocking python tests issue
