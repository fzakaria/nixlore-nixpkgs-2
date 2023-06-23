From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dictDBCollector: fix reproducibility with faketime
Date: Fri, 23 Jun 2023 18:02:22 +0000
Message-ID: <239423.patch.77acc364c4c2@nixpkgs.nixlore.dev>
In-Reply-To: <239423@nixpkgs.nixlore.dev>
References: <239423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239423/commits/77acc364c4c2c14def881001373bb6c369416b7e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a1cb0b40e0aa8c2a00702db66dd7273bc1b8028)
---
 pkgs/servers/dict/dictd-db-collector.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dict/dictd-db-collector.nix b/pkgs/servers/dict/dictd-db-collector.nix
index a0ad507c4664..793cbf66a46d 100644
--- a/pkgs/servers/dict/dictd-db-collector.nix
+++ b/pkgs/servers/dict/dictd-db-collector.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, dict }:
+{ stdenv, lib, dict, libfaketime }:
 ({ dictlist, allowList ? [ "127.0.0.1" ], denyList ? [ ] }:
 
 /*
@@ -56,7 +56,8 @@ let
         ln -s "$i".dict.dz
       else
         cp "$i".dict .
-        dictzip "$base".dict
+        source_date=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%F %T")
+        faketime -f "$source_date" dictzip "$base".dict
       fi
       ln -s "$i".index .
       dictfmt_index2word --locale $locale < "$base".index > "$base".word || true
@@ -76,6 +77,7 @@ in
 stdenv.mkDerivation {
   name = "dictd-dbs";
 
+  nativeBuildInputs = [ libfaketime ];
   buildInputs = [ dict ];
 
   dontUnpack = true;
