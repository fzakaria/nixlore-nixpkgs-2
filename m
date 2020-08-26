From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowsql: 1.2.5 -> 1.2.9
Date: Wed, 26 Aug 2020 13:26:01 +0000
Message-ID: <96374.patch.f8b3bdb0666c@nixpkgs.nixlore.dev>
In-Reply-To: <96374@nixpkgs.nixlore.dev>
References: <96374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96374/commits/f8b3bdb0666c7a37991634e6dfdfe7624fc8663e
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/snowsql/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/snowsql/default.nix b/pkgs/applications/misc/snowsql/default.nix
index a860b555b597..720ee5f67996 100644
--- a/pkgs/applications/misc/snowsql/default.nix
+++ b/pkgs/applications/misc/snowsql/default.nix
@@ -8,20 +8,17 @@
 
 stdenv.mkDerivation rec {
   pname = "snowsql";
-  version = "1.2.5";
+  majorVersion = "1.2";
+  version = "${majorVersion}.9";
 
   src = fetchurl {
-    url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/1.2/linux_x86_64/snowflake-snowsql-1.2.5-1.x86_64.rpm";
-    sha256 = "c66e2044640197f4a5b5a16b89e8e7c6a816aa539004a0fb016aab185795f2d5";
+    url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${majorVersion}/linux_x86_64/snowflake-snowsql-${version}-1.x86_64.rpm";
+    sha256 = "1k9dyr4vyqivpg054kbvs0jdwhbqbmlp9lsyxgazdsviw8ch70c8";
   };
 
   nativeBuildInputs = [ rpmextract makeWrapper ];
 
-  libPath =
-    stdenv.lib.makeLibraryPath
-      [
-        openssl
-      ];
+  libPath = stdenv.lib.makeLibraryPath [ openssl ];
 
   buildCommand = ''
     mkdir -p $out/bin/
@@ -37,7 +34,6 @@ stdenv.mkDerivation rec {
 
     makeWrapper $out/lib64/snowflake/snowsql/snowsql $out/bin/snowsql \
       --set LD_LIBRARY_PATH "${libPath}":"${placeholder "out"}"/lib64/snowflake/snowsql \
-
   '';
 
   meta = with stdenv.lib; {
