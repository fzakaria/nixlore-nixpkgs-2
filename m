From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C compiler doesn't find xmmintrin.h on aarch64 when compiling haskellPackages.crc32c
Date: Fri, 07 May 2021 12:00:19 +0000
Message-ID: <122014.c834310688@nixpkgs.nixlore.dev>
In-Reply-To: <122014@nixpkgs.nixlore.dev>
References: <122014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122014#issuecomment-834310688
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a guess, but `xmmintrin` implies to me "XMM intrinsics," where "XMM" is the old name for the x86 SIMD instruction set(s) (SSE, SSE2, SSE3, AVX, etc.). So my guess is that the build thinks its on an x86 platform when actually it's on ARM.

Indeed if you search the GCC code base, there are 2 archs with an `xmmintrin.h` file:

https://github.com/gcc-mirror/gcc/blob/master/gcc/config/i386/xmmintrin.h
https://github.com/gcc-mirror/gcc/blob/master/gcc/config/rs6000/xmmintrin.h
