From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] dictdDBs.wordnet: fix reproducibility with faketime
Date: Wed, 05 Jul 2023 23:04:15 +0000
Message-ID: <241788.patch.63a80c1f3c19@nixpkgs.nixlore.dev>
In-Reply-To: <241788@nixpkgs.nixlore.dev>
References: <241788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241788/commits/63a80c1f3c19a9172aef2a0a45ac4e1c2f2a7c68
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1fa6b683f5fa541b1aca5b5db4f9c32247489d0a)
---
 pkgs/servers/dict/dictd-wordnet.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/dict/dictd-wordnet.nix b/pkgs/servers/dict/dictd-wordnet.nix
index 663bd54897bf..d9f3c7a99c8c 100644
--- a/pkgs/servers/dict/dictd-wordnet.nix
+++ b/pkgs/servers/dict/dictd-wordnet.nix
@@ -1,10 +1,10 @@
-{lib, stdenv, python3, wordnet, writeScript}:
+{lib, stdenv, python3, wordnet, writeScript, libfaketime}:
 
 stdenv.mkDerivation rec {
   version = "542";
   pname = "dict-db-wordnet";
 
-  buildInputs = [python3 wordnet];
+  buildInputs = [python3 wordnet libfaketime];
   convert = ./wordnet_structures.py;
 
   builder = writeScript "builder.sh" ''
@@ -16,7 +16,8 @@ stdenv.mkDerivation rec {
       DATA="$DATA `echo $i | sed -e s,data,index,` $i";
     done
 
-    python ${convert} $DATA
+    source_date=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%F %T")
+    faketime -f "$source_date" python ${convert} $DATA
     echo en_US.UTF-8 > locale
   '';
 
