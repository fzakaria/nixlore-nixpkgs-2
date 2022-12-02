From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dictdDBs.wiktionary, dictdDBs.wordnet: make independent of CPython2
Date: Fri, 02 Dec 2022 12:07:50 +0000
Message-ID: <204099.patch.3d188263ea25@nixpkgs.nixlore.dev>
In-Reply-To: <204099@nixpkgs.nixlore.dev>
References: <204099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204099/commits/3d188263ea254dbc7403f86f96d26e78a29b4701
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dict/dictd-wordnet.nix      | 5 +++--
 pkgs/servers/dict/wiktionary/default.nix | 3 ++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/dict/dictd-wordnet.nix b/pkgs/servers/dict/dictd-wordnet.nix
index 8378102dac53..9b1863818456 100644
--- a/pkgs/servers/dict/dictd-wordnet.nix
+++ b/pkgs/servers/dict/dictd-wordnet.nix
@@ -1,5 +1,6 @@
-{lib, stdenv, python2, wordnet, writeScript}:
+{lib, stdenv, pypy2, wordnet, writeScript}:
 
+let python2 = pypy2; in
 stdenv.mkDerivation rec {
   version = "542";
   pname = "dict-db-wordnet";
@@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
       DATA="$DATA `echo $i | sed -e s,data,index,` $i";
     done
 
-    python ${convert} $DATA
+    ${python2.interpreter} ${convert} $DATA
     echo en_US.UTF-8 > locale
   '';
 
diff --git a/pkgs/servers/dict/wiktionary/default.nix b/pkgs/servers/dict/wiktionary/default.nix
index 03f60f694c53..eb32ae063a7e 100644
--- a/pkgs/servers/dict/wiktionary/default.nix
+++ b/pkgs/servers/dict/wiktionary/default.nix
@@ -1,5 +1,6 @@
-{ lib, stdenv, fetchurl, python2, dict, glibcLocales }:
+{ lib, stdenv, fetchurl, pypy2, dict, glibcLocales }:
 
+let python2 = pypy2; in
 stdenv.mkDerivation rec {
   pname = "dict-db-wiktionary";
   version = "20220420";
