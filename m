From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: put compiler-rt into bootstrap tarball
Date: Tue, 06 Oct 2020 07:16:42 +0000
Message-ID: <94426.c704081003@nixpkgs.nixlore.dev>
In-Reply-To: <94426@nixpkgs.nixlore.dev>
References: <94426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94426#issuecomment-704081003
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick sanity check:

### libclang_rt differences from current bootstrap tools to currently generated bootstrap tools
```
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.10.4.a
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.asan_osx_dynamic.dylib
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.cc_kext.a
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.osx.a
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.profile_osx.a
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.safestack_osx.a
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.stats_client_osx.a
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.stats_osx_dynamic.dylib
-lib/clang/CLANG_VERSION/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
```

### libclang_rt differences from currently generated bootstrap tools (`HEAD~`), to generated bootstrap tools as of this PR (`HEAD`)

```
+lib/darwin/libclang_rt.10.4.a
+lib/darwin/libclang_rt.asan_osx_dynamic.dylib
+lib/darwin/libclang_rt.cc_kext.a
+lib/darwin/libclang_rt.fuzzer_no_main_osx.a
+lib/darwin/libclang_rt.fuzzer_osx.a
+lib/darwin/libclang_rt.lsan_osx_dynamic.dylib
+lib/darwin/libclang_rt.osx.a
+lib/darwin/libclang_rt.profile_osx.a
+lib/darwin/libclang_rt.safestack_osx.a
+lib/darwin/libclang_rt.stats_client_osx.a
+lib/darwin/libclang_rt.stats_osx_dynamic.dylib
+lib/darwin/libclang_rt.ubsan_minimal_osx.a
+lib/darwin/libclang_rt.ubsan_minimal_osx_dynamic.dylib
+lib/darwin/libclang_rt.ubsan_osx.a
+lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
+lib/darwin/libclang_rt.xray-basic_osx.a
+lib/darwin/libclang_rt.xray-fdr_osx.a
+lib/darwin/libclang_rt.xray-profiling_osx.a
+lib/darwin/libclang_rt.xray_osx.a
+lib/libclang_rt.10.4.a
+lib/libclang_rt.asan_osx_dynamic.dylib
+lib/libclang_rt.cc_kext.a
+lib/libclang_rt.fuzzer_no_main_osx.a
+lib/libclang_rt.fuzzer_osx.a
+lib/libclang_rt.lsan_osx_dynamic.dylib
+lib/libclang_rt.osx.a
+lib/libclang_rt.profile_osx.a
+lib/libclang_rt.safestack_osx.a
+lib/libclang_rt.stats_client_osx.a
+lib/libclang_rt.stats_osx_dynamic.dylib
+lib/libclang_rt.ubsan_minimal_osx.a
+lib/libclang_rt.ubsan_minimal_osx_dynamic.dylib
+lib/libclang_rt.ubsan_osx.a
+lib/libclang_rt.ubsan_osx_dynamic.dylib
+lib/libclang_rt.xray-basic_osx.a
+lib/libclang_rt.xray-fdr_osx.a
+lib/libclang_rt.xray-profiling_osx.a
+lib/libclang_rt.xray_osx.a
```

In the above the `lib/libclang_rt*` files are symlinks to their `darwin/` counterparts.
