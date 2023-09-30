From: "Samuel Ainsworth" <sam.ainsworth@getcruise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jax: fix build on aarch64-darwin
Date: Sat, 30 Sep 2023 01:50:02 +0000
Message-ID: <258133.patch.97afe3b9eccf@nixpkgs.nixlore.dev>
In-Reply-To: <258133@nixpkgs.nixlore.dev>
References: <258133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258133/commits/97afe3b9eccf32f25cd4eb35a1cf1d508ba80959
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index a92148ada6bb..dbdf655e4007 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -94,6 +94,14 @@ buildPythonPackage rec {
     "test_for_loop_fixpoint_correctly_identifies_loop_varying_residuals_unrolled_for_loop"
     "testQdwhWithRandomMatrix3"
     "testScanGrad_jit_scan"
+
+    # See https://github.com/google/jax/issues/17867.
+    "test_array"
+    "test_async"
+    "test_copy0"
+    "test_device_put"
+    "test_make_array_from_callback"
+    "test_make_array_from_single_device_arrays"
   ];
 
   disabledTestPaths = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
