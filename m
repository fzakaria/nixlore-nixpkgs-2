From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stdenv/linux: avoid unnecessary rebuilds when rebootstrapping
Date: Sat, 07 Jan 2023 11:44:37 +0000
Message-ID: <209462.patch.3c29ce0d81d8@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462/commits/3c29ce0d81d894b401700a9ad68ef4079d4522fb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index eb7f97ac18a3..523acfe80f35 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -210,8 +210,15 @@ lib.optionals rebootstrap (import ./. (args // { rebootstrap = false; })) ++
     bootstrapTools =
       unpackBootstrapTools
         (if   rebootstrap
-         then prevStage.freshBootstrapTools.bootstrapFiles
-         else bootstrapFiles);
+         then (prevStage.freshBootstrapTools.override {
+           # Copy busybox from the original bootstrapFiles; it is
+           # safe to do this because it is statically linked.  This
+           # avoids having to rebuild a musl-gcc compiler (glibc
+           # doesn't know how to do static linking).
+           busyboxMinimal = prevStage.stdenv.bootstrapFiles.busybox;
+           # don't rebuild a custom compiler
+           bootGCC = prevStage.gcc.cc;
+         }).bootstrapFiles else bootstrapFiles);
   })
 
   # Build a dummy stdenv with no GCC or working fetchurl.  This is
@@ -520,7 +527,7 @@ lib.optionals rebootstrap (import ./. (args // { rebootstrap = false; })) ++
       inherit (prevStage.stdenv) fetchurlBoot;
 
       extraAttrs = {
-        inherit bootstrapTools;
+        inherit bootstrapTools bootstrapFiles;
         shellPackage = prevStage.bash;
       };
 
