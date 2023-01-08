From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] stdenv/linux: avoid unnecessary rebuilds when rebootstrapping
Date: Sun, 08 Jan 2023 00:58:22 +0000
Message-ID: <209601.patch.b5c952bd23d3@nixpkgs.nixlore.dev>
In-Reply-To: <209601@nixpkgs.nixlore.dev>
References: <209601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209601/commits/b5c952bd23d375125e9fa5423f94481e96631840
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index cfb18d46a0b2..6fcea6db14b9 100644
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
@@ -521,7 +528,7 @@ lib.optionals rebootstrap (import ./. (args // { rebootstrap = false; })) ++
       inherit (prevStage.stdenv) fetchurlBoot;
 
       extraAttrs = {
-        inherit bootstrapTools;
+        inherit bootstrapTools bootstrapFiles;
         shellPackage = prevStage.bash;
       };
 
