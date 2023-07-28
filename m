From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid opcode in libtiledb.so.2.8
Date: Fri, 28 Jul 2023 11:20:28 +0000
Message-ID: <245400.c1655517778@nixpkgs.nixlore.dev>
In-Reply-To: <245400@nixpkgs.nixlore.dev>
References: <245400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245400#issuecomment-1655517778
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #0  0x00007ffff307500f in _GLOBAL__sub_I_heap_profiler.cc () from /nix/store/a5nf0ad5nxibn676mnnh36igw29q6m7h-tiledb-2.8.3/lib/libtiledb.so.2.8

Yeah, it's a global constructor for `HeapProfiler heap_profiler;` from `tiledb/common/heap_profiler.cc`. Adding `makeFlags = [ "VERBOSE=1" ];` clearly shows that `-mavx2` gets added to every source file in `tiledb`, not just `shuffle-avx2` one.

Probably caused by https://github.com/TileDB-Inc/TileDB/blob/dev/CMakeLists.txt#L249

```
include(CheckAVX2Support)
CheckAVX2Support()
if (COMPILER_SUPPORTS_AVX2)
  add_compile_options(${COMPILER_AVX2_FLAG})
endif()
```

`add_compile_options(${COMPILER_AVX2_FLAG})` looks off.
