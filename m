From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libLAS: 1.8.1 -> unstable-2022-07-13
Date: Fri, 07 Oct 2022 19:02:41 +0000
Message-ID: <194966.patch.07ad59466a9b@nixpkgs.nixlore.dev>
In-Reply-To: <194966@nixpkgs.nixlore.dev>
References: <194966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194966/commits/07ad59466a9b854b5232ffacb55af26f17cc9637
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libLAS/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libLAS/default.nix b/pkgs/development/libraries/libLAS/default.nix
index 5d0f2ff56846..e38dbb1ace66 100644
--- a/pkgs/development/libraries/libLAS/default.nix
+++ b/pkgs/development/libraries/libLAS/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchurl, boost, cmake, gdal, libgeotiff, libtiff, LASzip2, fixDarwinDylibNames }:
+{ lib, stdenv, fetchFromGitHub, boost, cmake, gdal, libgeotiff, libtiff, LASzip2, fixDarwinDylibNames }:
 
 stdenv.mkDerivation rec {
   pname = "libLAS";
-  version = "1.8.1";
+  version = "unstable-2022-07-13";
 
-  src = fetchurl {
-    url = "https://download.osgeo.org/liblas/libLAS-${version}.tar.bz2";
-    sha256 = "0xjfxb3ydvr2258ji3spzyf81g9caap19ql2pk91wiivqsc4mnws";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "7a326b14780f9f28b4eb1228978f654d2e3f0079";
+    sha256 = "sha256-xwD7O1/7lR4i4hNEGBA1nVsb1V/n38zd4KT2zp9V+Zk=";
   };
 
   nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
