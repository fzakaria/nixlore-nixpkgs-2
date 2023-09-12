From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce a bazel-wrapper
Date: Tue, 12 Sep 2023 21:38:23 +0000
Message-ID: <226049.c1716487250@nixpkgs.nixlore.dev>
In-Reply-To: <226049@nixpkgs.nixlore.dev>
References: <226049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226049#issuecomment-1716487250
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to get tensorflow-lite to cross-compile for someone in the matrix cross channel, but couldn't and i'm not interested in bazel so I'm dumping this here.
```diff
diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
index 1ac08ce0cd2f..7f626827728f 100644
--- a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
+++ b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
@@ -12,10 +12,10 @@ let
   bazelDepsSha256ByBuildAndHost = {
     x86_64-linux = {
       x86_64-linux = "sha256-61qmnAB80syYhURWYJOiOnoGOtNa1pPkxfznrFScPAo=";
-      aarch64-linux = "sha256-sOIYpp98wJRz3RGvPasyNEJ05W29913Lsm+oi/aq/Ag=";
+      aarch64-linux = "sha256-WVOMYvwm6yHl3T4gS/7YWaN0CC9m1ayr3zIBQyaX6b8=";
     };
     aarch64-linux = {
-      aarch64-linux = "sha256-MJU4y9Dt9xJWKgw7iKW+9Ur856rMIHeFD5u05s+Q7rQ=";
+      aarch64-linux = "sha256-WVOMYvwm6yHl3T4gS/7YWaN0CC9m1ayr3zIBQyaX6b8=";
     };
   };
   bazelHostConfigName.aarch64-linux = "elinux_aarch64";
@@ -84,6 +84,11 @@ buildBazelPackage rec {
 
   postPatch = ''
     rm .bazelversion
+
+    substituteInPlace tensorflow/tools/toolchains/embedded/arm-linux/cc_config.bzl.tpl \
+      --replace '%{AARCH64_COMPILER_PATH}%/lib/gcc/aarch64-none-linux-gnu/11.3.1/include' "${lib.getDev stdenv.cc.libc}/include" \
+      --replace '%{AARCH64_COMPILER_PATH}%/aarch64-none-linux-gnu/include/c++/11.3.1/' "${lib.getDev stdenv.cc.libc}/include" \
+      --replace '%{AARCH64_COMPILER_PATH}%/bin/aarch64-none-linux-gnu-' "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}"
   '';
 
   preConfigure = ''
```
`pkgsCross.aarch64-multiplatform.tensorflow-lite`
```
ERROR: /build/output/external/XNNPACK/BUILD.bazel:2686:19: Compiling src/tables/exp2minus-k-over-2048.c failed: undeclared inclusion(s) in rule '@XNNPACK//:tables':
this rule is missing dependency declarations for the following files included by 'src/tables/exp2minus-k-over-2048.c':
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/stdc-predef.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/lib/gcc/aarch64-unknown-linux-gnu/12.3.0/include/stdint.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/stdint.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/libc-header-start.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/features.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/features-time64.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/wordsize.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/timesize.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/sys/cdefs.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/long-double.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/gnu/stubs.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/gnu/stubs-lp64.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/types.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/typesizes.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/time64.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/wchar.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/stdint-intn.h'
  '/nix/store/qmk2paipxchxncxnvr7mn12hvdfn59sg-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0/aarch64-unknown-linux-gnu/sys-include/bits/stdint-uintn.h'
  ```
