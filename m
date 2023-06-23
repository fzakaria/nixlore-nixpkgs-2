From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dictdDBs.wiktionary: fix reproducibility with faketime
Date: Fri, 23 Jun 2023 18:02:20 +0000
Message-ID: <239423.patch.c1608c26e335@nixpkgs.nixlore.dev>
In-Reply-To: <239423@nixpkgs.nixlore.dev>
References: <239423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239423/commits/c1608c26e33564584e71d73e7e81464f2b9baf5e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef0abc9df9e6205370156def19a827f994fd3bdb)
---
 pkgs/servers/dict/wiktionary/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/dict/wiktionary/default.nix b/pkgs/servers/dict/wiktionary/default.nix
index b15ece0e8512..8ec15db4f319 100644
--- a/pkgs/servers/dict/wiktionary/default.nix
+++ b/pkgs/servers/dict/wiktionary/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, python3, dict, glibcLocales }:
+{ lib, stdenv, fetchurl, python3, dict, glibcLocales, libfaketime }:
 
 stdenv.mkDerivation rec {
   pname = "dict-db-wiktionary";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "qsha26LL2513SDtriE/0zdPX1zlnpzk1KKk+R9dSdew=";
   };
 
-  nativeBuildInputs = [ python3 dict glibcLocales ];
+  nativeBuildInputs = [ python3 dict glibcLocales libfaketime ];
 
   dontUnpack = true;
 
@@ -17,8 +17,9 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/dictd/
     cd $out/share/dictd
 
-    ${python3.interpreter} -O ${./wiktionary2dict.py} "${src}"
-    dictzip wiktionary-en.dict
+    source_date=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%F %T")
+    faketime -f "$source_date" ${python3.interpreter} -O ${./wiktionary2dict.py} "${src}"
+    faketime -f "$source_date" dictzip wiktionary-en.dict
     echo en_US.UTF-8 > locale
   '';
 
