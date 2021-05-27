From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv/darwin: expose `codesign` on aarch64-darwinb
Date: Thu, 27 May 2021 05:36:13 +0000
Message-ID: <124570.patch.954e5cc06de0@nixpkgs.nixlore.dev>
In-Reply-To: <124570@nixpkgs.nixlore.dev>
References: <124570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124570/commits/954e5cc06de077bdc86a0da11c771c903c6db0d3
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages like emacs or qemu invoke `codesign` directly, so we should
make it available for them. Packages may reasonably assume that
building on aarch64-darwin means `codesign` is available, so this is
preferable to adding it on a per-package basis.
---
 pkgs/stdenv/darwin/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 36aecdb793a6..8229d31753e4 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -146,7 +146,8 @@ in rec {
         inherit config shell extraBuildInputs;
 
         extraNativeBuildInputs = extraNativeBuildInputs
-          ++ lib.optionals doUpdateAutoTools [ last.pkgs.updateAutotoolsGnuConfigScriptsHook ];
+          ++ lib.optionals doUpdateAutoTools [ last.pkgs.updateAutotoolsGnuConfigScriptsHook ]
+          ++ lib.optionals doSign [ last.pkgs.darwin.sigtool ];
 
         allowedRequisites = if allowedRequisites == null then null else allowedRequisites ++ [
           cc.expand-response-params cc.bintools
@@ -641,6 +642,7 @@ in rec {
 
     extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
       pkgs.updateAutotoolsGnuConfigScriptsHook
+      pkgs.darwin.sigtool
     ];
 
     extraBuildInputs = [ pkgs.darwin.CF ];
