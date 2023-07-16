From: "Jonathan Conder" <jono.conder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: strip debug symbols from libgcc output
Date: Sun, 16 Jul 2023 06:38:52 +0000
Message-ID: <243771.patch.1a5644d69ac3@nixpkgs.nixlore.dev>
In-Reply-To: <243771@nixpkgs.nixlore.dev>
References: <243771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243771/commits/1a5644d69ac3bf3d63148fd4c46f7342a678cf7d
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/strip-attributes.nix | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/strip-attributes.nix b/pkgs/development/compilers/gcc/common/strip-attributes.nix
index f2f0efb1264a..1b6e53cf83e5 100644
--- a/pkgs/development/compilers/gcc/common/strip-attributes.nix
+++ b/pkgs/development/compilers/gcc/common/strip-attributes.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, langJit }:
+{ lib, stdenv, langJit, enableShared }:
+
+let enableLibGccOutput =
+      !langJit &&
+      !stdenv.hostPlatform.isDarwin &&
+      enableShared
+      ;
+
+in
 
 {
   # Note [Cross-compiler stripping]
@@ -59,11 +67,19 @@
       )
       popd
 
+  '' + lib.optionalString enableLibGccOutput ''
+    ${/*keep indentation*/ ""}
+      pushd $libgcc
+      local -ar libgccTargetFiles=(
+        lib{,32,64}/*.{a,o,so*}
+      )
+      popd
+
   '' + ''
       eval "$oldOpts"
 
       stripDebugList="$stripDebugList ''${outHostFiles[*]} ''${libHostFiles[*]}"
-      stripDebugListTarget="$stripDebugListTarget ''${outTargetFiles[*]} ''${libTargetFiles[*]}"
+      stripDebugListTarget="$stripDebugListTarget ''${outTargetFiles[*]} ''${libTargetFiles[*]} ''${libgccTargetFiles[*]}"
     }
     updateDebugListPaths
   '';
