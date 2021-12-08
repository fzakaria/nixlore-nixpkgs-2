From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.postgis: fix the build when building with clang
Date: Wed, 08 Dec 2021 04:42:10 +0000
Message-ID: <149517.patch.58676126b923@nixpkgs.nixlore.dev>
In-Reply-To: <149517@nixpkgs.nixlore.dev>
References: <149517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149517/commits/58676126b9234528e0ac5f4f50025b044966aae7
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/postgis.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index 245ff62f7c03..9d09d53b7b2f 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -1,5 +1,5 @@
 { fetchurl
-, lib, stdenv
+, lib, stdenv, llvmPackages_latest
 , perl
 , libxml2
 , postgresql
@@ -26,7 +26,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libxml2 postgresql geos proj gdal json_c protobufc ]
                 ++ lib.optional stdenv.isDarwin libiconv;
-  nativeBuildInputs = [ perl pkg-config ];
+
+  nativeBuildInputs = [ perl pkg-config ]
+    # If building with clang, we need llvm here to prevent the build from failing on `llvm-lto: command not found`
+    ++ lib.optionals stdenv.cc.isClang [ llvmPackages_latest.llvm ];
+
   dontDisableStatic = true;
 
   # postgis config directory assumes /include /lib from the same root for json-c library
