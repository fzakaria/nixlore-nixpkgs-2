From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monetdb: 11.45.13 -> 11.45.17
Date: Sat, 10 Jun 2023 16:30:09 +0000
Message-ID: <237071.patch.c308e99e27ef@nixpkgs.nixlore.dev>
In-Reply-To: <237071@nixpkgs.nixlore.dev>
References: <237071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237071/commits/c308e99e27eff84ceb08b61445eeb6ec7e538e12
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/monetdb/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/monetdb/default.nix b/pkgs/servers/sql/monetdb/default.nix
index cd91f2ef63d6..c1c9829db425 100644
--- a/pkgs/servers/sql/monetdb/default.nix
+++ b/pkgs/servers/sql/monetdb/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "monetdb";
-  version = "11.45.13";
+  version = "11.45.17";
 
   src = fetchurl {
     url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${version}.tar.bz2";
-    sha256 = "sha256-TYTzC1oiU/YwrJNABwyA50qSB12cwrMurqYFVCtSAcc=";
+    sha256 = "sha256-sVRNnaklw2mHkTz8Kw6x8uPfdN+I1n1tOjHBslyMpGc=";
   };
 
   postPatch = ''
@@ -23,7 +23,8 @@ stdenv.mkDerivation rec {
       $out/bin/Mz.py \
       $out/bin/Mtest.py \
       $out/bin/sqlsample.pl \
-      $out/bin/malsample.pl
+      $out/bin/malsample.pl \
+      $out/bin/Mconvert.py
   '';
 
   nativeBuildInputs = [ cmake python3 ];
