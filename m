From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gcc: check that target libc was built with libgcc version matching gcc
Date: Tue, 15 Aug 2023 08:58:04 +0000
Message-ID: <249301.patch.82aece407c63@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/82aece407c63c1e271ec5619665dd768c872bf6b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/builder.nix          |  3 ++-
 .../compilers/gcc/common/libgcc.nix           | 20 +++++++++++++++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index d836930df18c..f825d32f906d 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -10,7 +10,8 @@ in
 
 originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
   passthru = let
-    target_libc = if stdenv.targetPlatform != stdenv.buildPlatform
+    target_libc = if finalAttrs.withoutTargetLibc then null
+                  else if finalAttrs.finalPackage.libcCross != null
                   then finalAttrs.finalPackage.libcCross
                   else finalAttrs.finalPackage.stdenv.cc.libc;
     target_libgcc = target_libc.passthru.libgcc or null;
diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index 4ab6eb2b3b44..803ae0b72cb2 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -16,6 +16,26 @@ drv: lib.pipe drv
 
 ([
 
+  # Check that the version of GCC exactly matches the version of
+  # libgcc (if any) used to build its target-glibc.  For an example
+  # of the problems that occur if this happens, see
+  # https://github.com/NixOS/nixpkgs/issues/244871
+  (pkg: pkg.overrideAttrs (finalAttrs: previousAttrs: {
+
+    # We put the assertion on the `meta` attribute to ensure that
+    # we can examine `finalAttrs` without creating any infinite
+    # recursions.  The meta checks (even the non-recursive ones)
+    # will force this assertion.
+    meta = let
+      inherit (finalAttrs) finalPackage;
+      inherit (finalPackage.passthru) target_libc target_libgcc;
+    in
+      assert (finalPackage.version != target_libgcc.version or finalPackage.version)
+             -> throw
+               "${finalPackage.name} version does not match target libgcc version ${target_libgcc.name} (from target libc ${target_libc.name})";
+      previousAttrs.meta;
+  }))
+
   (pkg: pkg.overrideAttrs (previousAttrs:
     lib.optionalAttrs (
       targetPlatform != hostPlatform &&
