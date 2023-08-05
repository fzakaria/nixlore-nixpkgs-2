From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig_0_9: refactor
Date: Sat, 05 Aug 2023 14:24:08 +0000
Message-ID: <247337.patch.b299125afa62@nixpkgs.nixlore.dev>
In-Reply-To: <247337@nixpkgs.nixlore.dev>
References: <247337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247337/commits/b299125afa621ab206b6f0836d1afcdbef55dca3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- set env.ZIG_GLOBAL_CACHE_DIR instead of preBuild
- use installCheckPhase instead of checkPhase
---
 pkgs/development/compilers/zig/0.9.1.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/zig/0.9.1.nix b/pkgs/development/compilers/zig/0.9.1.nix
index 908d9a49cd6c..3980f1501eee 100644
--- a/pkgs/development/compilers/zig/0.9.1.nix
+++ b/pkgs/development/compilers/zig/0.9.1.nix
@@ -54,9 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     llvm
   ]);
 
-  preBuild = ''
-    export HOME=$TMPDIR;
-  '';
+  env.ZIG_GLOBAL_CACHE_DIR = "$TMPDIR/zig-cache";
 
   cmakeFlags = [
     # file RPATH_CHANGE could not write new RPATH
@@ -66,12 +64,14 @@ stdenv.mkDerivation (finalAttrs: {
     "-DZIG_TARGET_MCPU=baseline"
   ];
 
-  doCheck = true;
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/zig test --cache-dir "$TMPDIR/cache-dir" -I $src/test $src/test/behavior.zig
 
-  checkPhase = ''
-    runHook preCheck
-    ./zig test --cache-dir "$TMPDIR" -I $src/test $src/test/behavior.zig
-    runHook postCheck
+    runHook postInstallCheck
   '';
 
   meta = {
