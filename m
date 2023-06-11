From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volk: add -DVOLK_CPU_FEATURES=OFF if isPower64
Date: Sun, 11 Jun 2023 23:56:39 +0000
Message-ID: <237267.patch.5c2c3b44d37c@nixpkgs.nixlore.dev>
In-Reply-To: <237267@nixpkgs.nixlore.dev>
References: <237267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237267/commits/5c2c3b44d37c160f567990f76930693c8b26a068
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three of the volk tests segfault on powerpc64le without
`-DVOLK_CPU_FEATURES=OFF`.  Let's add `-DVOLK_CPU_FEATURES=OFF` so
the tests pass.

```
volk> 136/139 Test #135: qa_volk_8u_conv_k7_r2puppet_8u .......................   Passed    0.03 sec
volk> 137/139 Test  #97: qa_volk_32fc_s32fc_multiply_32fc .....................***Failed    0.16 sec
volk> RUN_VOLK_TESTS: volk_32fc_s32fc_multiply_32fc(131071,1)
volk> /build/source/build/lib/volk_32fc_s32fc_multiply_32fc_test.sh: line 6:  1388 Segmentation fault      (core dumped) volk_test_all volk_32fc_s32fc_multiply_32fc
volk> 138/139 Test #107: qa_volk_32fc_x2_s32fc_multiply_conjugate_add_32fc ....***Failed    0.15 sec
volk> RUN_VOLK_TESTS: volk_32fc_x2_s32fc_multiply_conjugate_add_32fc(131071,1)
volk> Volk warning: no arch found, returning generic impl
volk> /build/source/build/lib/volk_32fc_x2_s32fc_multiply_conjugate_add_32fc_test.sh: line 6:  1407 Segmentation fault      (core dumped) volk_test_all volk_32fc_x2_s32fc_multiply_conjugate_add_32fc
volk> 139/139 Test  #98: qa_volk_32fc_s32fc_rotatorpuppet_32fc ................***Failed    0.17 sec
volk> RUN_VOLK_TESTS: volk_32fc_s32fc_rotatorpuppet_32fc(131071,1)
volk> /build/source/build/lib/volk_32fc_s32fc_rotatorpuppet_32fc_test.sh: line 6:  1390 Segmentation fault      (core dumped) volk_test_all volk_32fc_s32fc_rotatorpuppet_32fc
volk> 98% tests passed, 3 tests failed out of 139
volk> Total Test time (real) =   0.37 sec
volk> The following tests FAILED:
volk>          97 - qa_volk_32fc_s32fc_multiply_32fc (Failed)
volk>          98 - qa_volk_32fc_s32fc_rotatorpuppet_32fc (Failed)
volk>         107 - qa_volk_32fc_x2_s32fc_multiply_conjugate_add_32fc (Failed)
volk> Errors while running CTest
volk> make: *** [Makefile:71: test] Error 8
error: build of '/nix/store/0z75gmgmgvdddzl6m0qblbnxrzaddjhy-volk-3.0.0.drv' on 'ssh://root@sterling' failed: builder for '/nix/store/0z75gmgmgvdddzl6m0qblbnxrzaddjhy-volk-3.0.0.drv' failed with exit code 2
error: builder for '/nix/store/0z75gmgmgvdddzl6m0qblbnxrzaddjhy-volk-3.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > 98% tests passed, 3 tests failed out of 139
       >
       > Total Test time (real) =   0.37 sec
       >
       > The following tests FAILED:
       >          97 - qa_volk_32fc_s32fc_multiply_32fc (Failed)
       >          98 - qa_volk_32fc_s32fc_rotatorpuppet_32fc (Failed)
       >         107 - qa_volk_32fc_x2_s32fc_multiply_conjugate_add_32fc (Failed)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run 'nix log /nix/store/0z75gmgmgvdddzl6m0qblbnxrzaddjhy-volk-3.0.0.drv'.
```
---
 pkgs/development/libraries/volk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/volk/default.nix b/pkgs/development/libraries/volk/default.nix
index 7271a700e92d..c25ac5b8d068 100644
--- a/pkgs/development/libraries/volk/default.nix
+++ b/pkgs/development/libraries/volk/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = lib.optionals (!enableModTool) [
     "-DENABLE_MODTOOL=OFF"
+  ] ++ lib.optionals (stdenv.hostPlatform.isPower64) [
+    "-DVOLK_CPU_FEATURES=OFF"
   ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
     "-DVOLK_CPU_FEATURES=OFF"
     # offset 17912 in1: -0.0366274 in2: -0.0366173 tolerance was: 1e-05
