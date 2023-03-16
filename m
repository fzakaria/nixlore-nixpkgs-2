From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Thu, 16 Mar 2023 14:18:10 +0000
Message-ID: <220341.c1472070023@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1472070023
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I've no idea what's happening, but I'm looking at:

```
E   ImportError: /nix/store/yiflcg7zmirny3654g8l8f85sz958gqk-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/hvs05k932v31cfckv49nx1pin0qjd20v-python3.10-scipy-1.10.1/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so)
```

This appears to mean that `_highs_wrapper.whatever` wants libstdc++ 3.4.30, and tried to look it up in gcc11's libstdc++ which hasn't got it:

```console
❯ objdump -T /nix/store/yiflcg7zmirny3654g8l8f85sz958gqk-gcc-11.3.0-lib/lib/libstdc++.so.6 | rg 'GLIBCXX_3.4.30
❯ objdump -T '/nix/store/hvs05k932v31cfckv49nx1pin0qjd20v-python3.10-scipy-1.10.1/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so' | rg GLIBCXX_3.4.3
0000000000000000      DF *UND*  0000000000000000 (GLIBCXX_3.4.30) _ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE
```


It would seem that libstdc++ is DT_NEEDED for scipy-whatever-wrapper:
```
❯ patchelf --print-needed '/nix/store/hvs05k932v31cfckv49nx1pin0qjd20v-python3.10-scipy-1.10.1/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so'
libstdc++.so.6
libm.so.6
libgcc_s.so.1
libc.so.6
ld-linux-x86-64.so.2
```

And it expects to get it from `gfortran`, idk why:
```
❯ patchelf --print-rpath '/nix/store/hvs05k932v31cfckv49nx1pin0qjd20v-python3.10-scipy-1.10.1/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so'
/nix/store/8bmp6r3a0xfha3wj36phlc47clh9w81l-glibc-2.35-224/lib:/nix/store/zmln2p5q1swj2dxqbzq7rcnm74wa584v-gfortran-12.2.0-lib/lib
```

We can see that `gfortran`'s libstdc++ has the looked for symbols:
```
❯ objdump -T /nix/store/zmln2p5q1swj2dxqbzq7rcnm74wa584v-gfortran-12.2.0-lib/lib/libstdc++.so | rg GLIBCXX_3.4.30
0000000000000000 g    DO *ABS*  0000000000000000  GLIBCXX_3.4.30 GLIBCXX_3.4.30
000000000015d930  w   DF .text  000000000000186b  GLIBCXX_3.4.30 _ZNKSt8time_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE21_M_extract_via_formatES3_S3_RSt8ios_baseRSt12_Ios_IostateP2tmPKwRSt16__time_get_state
00000000000d9f00 g    DF .text  000000000000000c  GLIBCXX_3.4.30 _ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE
0000000000110bc0  w   DF .text  0000000000001e83  GLIBCXX_3.4.30 _ZNKSt7__cxx118time_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE21_M_extract_via_formatES4_S4_RSt8ios_baseRSt12_Ios_IostateP2tmPKwRSt16__time_get_state
0000000000136b60  w   DF .text  00000000000017b2  GLIBCXX_3.4.30 _ZNKSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE21_M_extract_via_formatES3_S3_RSt8ios_baseRSt12_Ios_IostateP2tmPKcRSt16__time_get_state
000000000012abb0  w   DF .text  0000000000000010  GLIBCXX_3.4.30 _ZNKSt11__timepunctIcE15_M_am_pm_formatEPPKc
00000000000dca50 g    DF .text  000000000000005e  GLIBCXX_3.4.30 _ZSt21__glibcxx_assert_failPKciS0_S0_
0000000000105c80  w   DF .text  0000000000002285  GLIBCXX_3.4.30 _ZNKSt7__cxx118time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE21_M_extract_via_formatES4_S4_RSt8ios_baseRSt12_Ios_IostateP2tmPKcRSt16__time_get_state
00000000000c8180 g    DF .text  000000000000043e  GLIBCXX_3.4.30 _ZNSt16__time_get_state17_M_finalize_stateEP2tm
0000000000151550  w   DF .text  0000000000000010  GLIBCXX_3.4.30 _ZNKSt11__timepunctIwE15_M_am_pm_formatEPPKw
```

Could it be that when python the interpreter dlopen's jaxlib the symbols from libstdc++ found through jaxlib's runpath end up in some uhghh process-global namespace, and that by the time python dlopen's scipy it already ignores all the look ups for libstdc++? Frankly, I can't say I understand the mechanics too well
