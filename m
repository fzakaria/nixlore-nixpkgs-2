From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdlib 1.7.0 linker command failed in aarch64-darwin
Date: Wed, 13 Oct 2021 08:48:47 +0000
Message-ID: <140751.c942075111@nixpkgs.nixlore.dev>
In-Reply-To: <140751@nixpkgs.nixlore.dev>
References: <140751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140751#issuecomment-942075111
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe compiler-rt-libc is missing some files on the arm platform? @vyorkin
```console
ls na72pj8gy1gyqd0llz6myvk8dzd4q5i0-compiler-rt-libc-7.1.0/lib/darwin/ 
```
```
.r--r--r--  17k root  1 Jan  1970 libclang_rt.10.4.a
.r-xr-xr-x 818k root  1 Jan  1970 libclang_rt.asan_osx_dynamic.dylib
.r--r--r-- 111k root  1 Jan  1970 libclang_rt.cc_kext.a
.r--r--r-- 525k root  1 Jan  1970 libclang_rt.fuzzer_no_main_osx.a
.r--r--r-- 526k root  1 Jan  1970 libclang_rt.fuzzer_osx.a
.r-xr-xr-x 280k root  1 Jan  1970 libclang_rt.lsan_osx_dynamic.dylib
.r--r--r-- 150k root  1 Jan  1970 libclang_rt.osx.a
.r--r--r--  95k root  1 Jan  1970 libclang_rt.profile_osx.a
.r--r--r-- 296k root  1 Jan  1970 libclang_rt.safestack_osx.a
.r--r--r-- 2.4k root  1 Jan  1970 libclang_rt.stats_client_osx.a
.r-xr-xr-x 207k root  1 Jan  1970 libclang_rt.stats_osx_dynamic.dylib
.r--r--r--  16k root  1 Jan  1970 libclang_rt.ubsan_minimal_osx.a
.r-xr-xr-x  20k root  1 Jan  1970 libclang_rt.ubsan_minimal_osx_dynamic.dylib
.r--r--r-- 545k root  1 Jan  1970 libclang_rt.ubsan_osx.a
.r-xr-xr-x 256k root  1 Jan  1970 libclang_rt.ubsan_osx_dynamic.dylib
.r--r--r--  22k root  1 Jan  1970 libclang_rt.xray-basic_osx.a
.r--r--r--  37k root  1 Jan  1970 libclang_rt.xray-fdr_osx.a
.r--r--r--  46k root  1 Jan  1970 libclang_rt.xray-profiling_osx.a
.r--r--r-- 647k root  1 Jan  1970 libclang_rt.xray_osx.a
```
```console
ls ij0hwdxfbdpp8z7zibxf0czfggghx5m4-compiler-rt-libc-11.1.0/lib/darwin
```
```
.r--r--r-- 109k root  1 Jan  1970 libclang_rt.cc_kext.a
.r--r--r-- 122k root  1 Jan  1970 libclang_rt.osx.a
```
