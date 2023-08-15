From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] gcc: add passthru.{target_libc,target_libgcc}
Date: Tue, 15 Aug 2023 08:57:58 +0000
Message-ID: <249301.patch.627cf7c0c850@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/627cf7c0c8504c79fbbb5afa1d5ba5887c99da21
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 6df4e32ddb76..d836930df18c 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -9,7 +9,14 @@ let
 in
 
 originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
-  passthru = (originalAttrs.passthru or {}) // { inherit forceLibgccToBuildCrtStuff; };
+  passthru = let
+    target_libc = if stdenv.targetPlatform != stdenv.buildPlatform
+                  then finalAttrs.finalPackage.libcCross
+                  else finalAttrs.finalPackage.stdenv.cc.libc;
+    target_libgcc = target_libc.passthru.libgcc or null;
+  in (originalAttrs.passthru or {}) // {
+    inherit forceLibgccToBuildCrtStuff target_libc target_libgcc;
+  };
   preUnpack = ''
     oldOpts="$(shopt -po nounset)" || true
     set -euo pipefail
