From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Apply suggestions from code review
Date: Mon, 29 Mar 2021 17:04:09 +0000
Message-ID: <117955.patch.9c3d134a2919@nixpkgs.nixlore.dev>
In-Reply-To: <117955@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955/commits/9c3d134a291987cc9b355704b379389c77046fc5
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/filesystems/nullfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
index e5ce4021701d..5090703abc88 100644
--- a/pkgs/tools/filesystems/nullfs/default.nix
+++ b/pkgs/tools/filesystems/nullfs/default.nix
@@ -1,7 +1,6 @@
 { lib, stdenv, fetchFromGitHub, kernel }:
 
 stdenv.mkDerivation rec {
-
   pname = "nullfs";
   version = "0.3";
   name = "${pname}-${version}+linux-${kernel.version}";
@@ -33,6 +32,7 @@ stdenv.mkDerivation rec {
     runHook preBuild
     # workaround for broken Makefile
     make -j$NIX_BUILD_CORES -C "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" M="$out/build" modules
+    runHook postBuild
   '';
 
   installPhase = ''
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
       mount -t nullfs nullfs /tmp/nullfs
     '';
     homepage = "https://github.com/abbbi/nullfsvfs";
-    license = licenses.gpl1;
+    license = licenses.gpl1Only;
     platforms = platforms.linux;
   };
 }
