From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matio: build with cmake, fixes cross compilation
Date: Thu, 27 Apr 2023 02:43:09 +0000
Message-ID: <228438.patch.3c015772bf53@nixpkgs.nixlore.dev>
In-Reply-To: <228438@nixpkgs.nixlore.dev>
References: <228438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228438/commits/3c015772bf5396fb0b4e571d9497299cd3477c25
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/matio/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/matio/default.nix b/pkgs/development/libraries/matio/default.nix
index a1aee4dd8f51..b53c748e933a 100644
--- a/pkgs/development/libraries/matio/default.nix
+++ b/pkgs/development/libraries/matio/default.nix
@@ -1,12 +1,24 @@
-{ lib, stdenv, fetchurl }:
+{ lib
+, stdenv
+, fetchurl
+, cmake
+}:
+
 stdenv.mkDerivation rec {
   pname = "matio";
   version = "1.5.23";
+
   src = fetchurl {
     url = "mirror://sourceforge/matio/${pname}-${version}.tar.gz";
     sha256 = "sha256-n5Hq5mHfRupTwxGhstz/cgUQlbAjxhLXy/wJQGyfTW4=";
   };
 
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DMATIO_MAT73=OFF" # requires hdf5 with does not cross compile yet
+  ];
+
   meta = with lib; {
     description = "A C library for reading and writing Matlab MAT files";
     homepage = "http://matio.sourceforge.net/";
