From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Fri, 27 Nov 2020 11:40:18 +0000
Message-ID: <104658.c734793864@nixpkgs.nixlore.dev>
In-Reply-To: <104658@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-734793864
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm having trouble building libime, relevant build logs:
> > ```
> > builder for '/nix/store/dxh4sd8lnjw0w6l1ffcjrbqw6jkddsxk-libime-1.0.1.drv' failed with exit code 2; last 10 log lines:
> >   cd /build/source/build/src/libime/core && /nix/store/s3j2gpc2s7cdn2wafm192jfp9k8jfvhs-gcc-wrapper-9.3.0/bin/g++ -DKENLM_MAX_ORDER=3 -DNDEBUG -I/build/source/build -I/build/source/src/libime/core/kenlm -Wall -Wextra  -O3 -DNDEBUG -fvisibility=hidden -fvisibility-inlines-hidden -fPIC -std=c++17 -o CMakeFiles/kenlm.dir/kenlm/util/usage.cc.o -c /build/source/src/libime/core/kenlm/util/usage.cc
> >   [ 28%] Linking CXX static library libkenlm.a
> >   cd /build/source/build/src/libime/core && /nix/store/21cib7707fqxwg9xpjx0hfa5p9bx8hvh-cmake-3.18.4/bin/cmake -P CMakeFiles/kenlm.dir/cmake_clean_target.cmake
> >   cd /build/source/build/src/libime/core && /nix/store/21cib7707fqxwg9xpjx0hfa5p9bx8hvh-cmake-3.18.4/bin/cmake -E cmake_link_script CMakeFiles/kenlm.dir/link.txt --verbose=1
> >   /nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ar qc libkenlm.a CMakeFiles/kenlm.dir/kenlm/lm/bhiksha.cc.o CMakeFiles/kenlm.dir/kenlm/lm/binary_format.cc.o CMakeFiles/kenlm.dir/kenlm/lm/config.cc.o CMakeFiles/kenlm.dir/kenlm/lm/lm_exception.cc.o CMakeFiles/kenlm.dir/kenlm/lm/model.cc.o CMakeFiles/kenlm.dir/kenlm/lm/quantize.cc.o CMakeFiles/kenlm.dir/kenlm/lm/read_arpa.cc.o CMakeFiles/kenlm.dir/kenlm/lm/search_hashed.cc.o CMakeFiles/kenlm.dir/kenlm/lm/search_trie.cc.o CMakeFiles/kenlm.dir/kenlm/lm/sizes.cc.o CMakeFiles/kenlm.dir/kenlm/lm/trie.cc.o CMakeFiles/kenlm.dir/kenlm/lm/trie_sort.cc.o CMakeFiles/kenlm.dir/kenlm/lm/value_build.cc.o CMakeFiles/kenlm.dir/kenlm/lm/virtual_interface.cc.o CMakeFiles/kenlm.dir/kenlm/lm/vocab.cc.o CMakeFiles/kenlm.dir/kenlm/util/bit_packing.cc.o CMakeFiles/kenlm.dir/kenlm/util/double-conversion/bignum-dtoa.cc.o CMakeFiles/kenlm.dir/kenlm/util/double-conversion/bignum.cc.o CMakeFiles/kenlm.dir/kenlm/util/double-conversion/cached-powers.cc.o CMakeFiles/kenlm.dir/kenlm/util/double-conversion/diy-fp.cc.o CMakeFiles/kenlm.dir/kenlm/util/double-conversion/double-conversion.cc.o CMakeFiles/kenlm.dir/kenlm/util/double-conversion/fast-dtoa.cc.o CMakeFiles/kenlm.dir/kenlm/util/double-conversion/fixed-dtoa.cc.o CMakeFiles/kenlm.dir/kenlm/util/double-conversion/strtod.cc.o CMakeFiles/kenlm.dir/kenlm/util/ersatz_progress.cc.o CMakeFiles/kenlm.dir/kenlm/util/exception.cc.o CMakeFiles/kenlm.dir/kenlm/util/file.cc.o CMakeFiles/kenlm.dir/kenlm/util/file_piece.cc.o CMakeFiles/kenlm.dir/kenlm/util/float_to_string.cc.o CMakeFiles/kenlm.dir/kenlm/util/integer_to_string.cc.o CMakeFiles/kenlm.dir/kenlm/util/mmap.cc.o CMakeFiles/kenlm.dir/kenlm/util/murmur_hash.cc.o CMakeFiles/kenlm.dir/kenlm/util/parallel_read.cc.o CMakeFiles/kenlm.dir/kenlm/util/pool.cc.o CMakeFiles/kenlm.dir/kenlm/util/read_compressed.cc.o CMakeFiles/kenlm.dir/kenlm/util/scoped.cc.o CMakeFiles/kenlm.dir/kenlm/util/spaces.cc.o CMakeFiles/kenlm.dir/kenlm/util/string_piece.cc.o CMakeFiles/kenlm.dir/kenlm/util/usage.cc.o
> >   /nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ranlib libkenlm.a
> >   make[2]: Leaving directory '/build/source/build'
> >   [ 28%] Built target kenlm
> >   make[1]: Leaving directory '/build/source/build'
> >   make: *** [Makefile:163: all] Error 2
> > ```
> > 
> > 
> > not sure what caused the build to fail tho
> 
> I can't see a full log, but if the error was caused by linking `std::filesystem>`, try use GCC 9.

full build log: https://fars.ee/1Ria
The GCC version in use is 9.3.0.
