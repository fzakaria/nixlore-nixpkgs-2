From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 08:43:07 +0000
Message-ID: <209870.c1502922491@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1502922491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't apply as-is.  After some hack I instead got the same error with a different header:
```
In file included from /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/limits.h:61,
                 from /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include-fixed/limits.h:203,
                 from /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include-fixed/syslimits.h:7,
                 from /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include-fixed/limits.h:34,
                 from /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/climits:41,
                 from /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/ratio:81,
                 from /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/chrono:831,
                 from /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/__threading_support:15,
                 from /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/atomic:582,
                 from /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/__memory/shared_ptr.h:35,
                 from /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/memory:682,
                 from /build/source/compiler-rt/lib/fuzzer/FuzzerDefs.h:18,
                 from /build/source/compiler-rt/lib/fuzzer/FuzzerCommand.h:15,
                 from /build/source/compiler-rt/lib/fuzzer/FuzzerFork.cpp:11:
/nix/store/wb2dlc8kpvrn960vq7j7c8822pi43n48-glibc-2.37-8-dev/include/limits.h:124:26: error: no include path in which to search for limits.h
  124 | # include_next <limits.h>
```
EDIT: if I hack that the same way, the errors get much worse even.  But it's not like I really tried to understand; I might be doing it wrong.
