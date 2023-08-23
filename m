From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.input-overlay: 5.0.0 -> 5.0.4
Date: Wed, 23 Aug 2023 12:56:07 +0000
Message-ID: <250960.c1689914525@nixpkgs.nixlore.dev>
In-Reply-To: <250960@nixpkgs.nixlore.dev>
References: <250960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250960#issuecomment-1689914525
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like SDL2 was added. [univrsal/input-overlay@4d7e7d9](https://github.com/univrsal/input-overlay/commit/4d7e7d9592f15f48fb068114bc4c37482599a45e)

Tried adding `SDL2` to `nativeBuildInputs` but that results in error. @keenanweaver  Do you know how to fix this?


```
warning: Git tree '/home/pinpox/code/github.com/NixOS/nixpkgs' is dirty
error: builder for '/nix/store/7yv21h88miph8z2yssrg3gdv1zqmvl9z-obs-input-overlay-5.0.4.drv' failed with exit code 2;
       last 10 log lines:
       >       |                   ^~~~~~~~~~~~~~~~~~
       >       |                   _mm_cvtepi64_epi32
       > /nix/store/nd4dhnbh1wagnxh2fzd3cqb8ifzl2r43-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include/avx512bf16vlintrin.h: In function '__m128 _mm_mask_cvtpbh_ps(__m128, __mmask8, __m128bh)':
       > /nix/store/nd4dhnbh1wagnxh2fzd3cqb8ifzl2r43-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include/avx512bf16vlintrin.h:228:48: error: '_mm_cvtepi16_epi32' was not declared in this scope; did you mean '_mm_cvtepi64_epi32'?
       >   228 |          (__m128i)__S, (__mmask8)__U, (__m128i)_mm_cvtepi16_epi32 (
       >       |                                                ^~~~~~~~~~~~~~~~~~
       >       |                                                _mm_cvtepi64_epi32
       > make[2]: *** [CMakeFiles/input-overlay.dir/build.make:258: CMakeFiles/input-overlay.dir/src/util/element/element_analog_stick.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:102: CMakeFiles/input-overlay.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/7yv21h88miph8z2yssrg3gdv1zqmvl9z-obs-input-overlay-5.0.4.drv'.
```
