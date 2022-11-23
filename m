From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 32 bit with address sanitizer missing libclang_rt.lsan-i386.a
Date: Wed, 23 Nov 2022 11:30:24 +0000
Message-ID: <201199.c1324912190@nixpkgs.nixlore.dev>
In-Reply-To: <201199@nixpkgs.nixlore.dev>
References: <201199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201199#issuecomment-1324912190
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok makes sense then. Note that the 64bit version does not suffer from the same issue: it does compile but then it's impossible to run the binary:
```
# Replace clang_14 with clang_10 in the above flake
$ nix build .#hello
$ ./result/bin/a.out
==637860==ERROR: LeakSanitizer failed to allocate 0x0 (0) bytes of SetAlternateSignalStack (error code: 22)
==637860==Process memory map follows:
        0x000000400000-0x000000404000   /nix/store/vrrg6lrqr50ibrhb1a9gw66nn5qhc6b0--/bin/a.out
        0x000000404000-0x00000042f000   /nix/store/vrrg6lrqr50ibrhb1a9gw66nn5qhc6b0--/bin/a.out
        0x00000042f000-0x000000441000   /nix/store/vrrg6lrqr50ibrhb1a9gw66nn5qhc6b0--/bin/a.out
        0x000000441000-0x000000442000   /nix/store/vrrg6lrqr50ibrhb1a9gw66nn5qhc6b0--/bin/a.out
        0x000000442000-0x000000445000   /nix/store/vrrg6lrqr50ibrhb1a9gw66nn5qhc6b0--/bin/a.out
        0x000000445000-0x000000cd9000
        0x600000000000-0x640000000000
        0x640000000000-0x640000003000
        0x7f6851900000-0x7f6852100000
        0x7f6852100000-0x7f6852200000
        0x7f6852300000-0x7f6852400000
        0x7f68524e0000-0x7f6852700000
        0x7f6852800000-0x7f6852900000
        0x7f68529ad000-0x7f68529dd000
        0x7f68529dd000-0x7f6852a05000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
        0x7f6852a05000-0x7f6852b7b000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
        0x7f6852b7b000-0x7f6852bd3000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
        0x7f6852bd3000-0x7f6852bd7000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
        0x7f6852bd7000-0x7f6852bd9000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
        0x7f6852bd9000-0x7f6852be8000
        0x7f6852be8000-0x7f6852beb000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libgcc_s.so.1
        0x7f6852beb000-0x7f6852bfc000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libgcc_s.so.1
        0x7f6852bfc000-0x7f6852bff000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libgcc_s.so.1
        0x7f6852bff000-0x7f6852c00000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libgcc_s.so.1
        0x7f6852c00000-0x7f6852c01000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libgcc_s.so.1
        0x7f6852c01000-0x7f6852c02000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libgcc_s.so.1
        0x7f6852c02000-0x7f6852c03000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libdl.so.2
        0x7f6852c03000-0x7f6852c04000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libdl.so.2
        0x7f6852c04000-0x7f6852c05000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libdl.so.2
        0x7f6852c05000-0x7f6852c06000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libdl.so.2
        0x7f6852c06000-0x7f6852c07000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libdl.so.2
        0x7f6852c07000-0x7f6852c15000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libm.so.6
        0x7f6852c15000-0x7f6852c88000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libm.so.6
        0x7f6852c88000-0x7f6852ce5000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libm.so.6
        0x7f6852ce5000-0x7f6852ce6000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libm.so.6
        0x7f6852ce6000-0x7f6852ce7000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libm.so.6
        0x7f6852ce7000-0x7f6852ce8000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/librt.so.1
        0x7f6852ce8000-0x7f6852ce9000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/librt.so.1
        0x7f6852ce9000-0x7f6852cea000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/librt.so.1
        0x7f6852cea000-0x7f6852ceb000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/librt.so.1
        0x7f6852ceb000-0x7f6852cec000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/librt.so.1
        0x7f6852cec000-0x7f6852ced000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libpthread.so.0
        0x7f6852ced000-0x7f6852cee000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libpthread.so.0
        0x7f6852cee000-0x7f6852cef000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libpthread.so.0
        0x7f6852cef000-0x7f6852cf0000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libpthread.so.0
        0x7f6852cf0000-0x7f6852cf1000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libpthread.so.0
        0x7f6852cf1000-0x7f6852cf3000
        0x7f6852cf3000-0x7f6852cf5000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/ld-linux-x86-64.so.2
        0x7f6852cf5000-0x7f6852d1c000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/ld-linux-x86-64.so.2
        0x7f6852d1c000-0x7f6852d28000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/ld-linux-x86-64.so.2
        0x7f6852d28000-0x7f6852d2a000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/ld-linux-x86-64.so.2
        0x7f6852d2a000-0x7f6852d2c000   /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/ld-linux-x86-64.so.2
        0x7fffc84d7000-0x7fffc84fe000   [stack]
        0x7fffc858d000-0x7fffc8591000   [vvar]
        0x7fffc8591000-0x7fffc8593000   [vdso]
        0xffffffffff600000-0xffffffffff601000   [vsyscall]
==637860==End of process memory map.
==637860==Sanitizer CHECK failed: /build/compiler-rt-10.0.1.src/lib/sanitizer_common/sanitizer_common.cpp:54 ((0 && "unable to mmap")) != (0) (0, 0)
```
