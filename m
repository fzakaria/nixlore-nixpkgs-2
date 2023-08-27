From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] mozc: refactor dictionary array so that it is override-able
Date: Sun, 27 Aug 2023 03:32:32 +0000
Message-ID: <251706.patch.7ed73894fae3@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/7ed73894fae38c461b6f30c7aeaba715b1e34428
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 28 +++++++++++----------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index 5a417d355b20a..6509ec63a1618 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -10,6 +10,16 @@
 , qtwayland
 , ruby
 , wrapQtAppsHook
+, dictionaries ? [
+    "alt-cannadic"
+    "edict2"
+    "jawiki"
+    "neologd"
+    "personal-names"
+    "place-names"
+    "skk-jisyo"
+    "sudachidict"
+  ]
 }:
 
 buildBazelPackage {
@@ -176,20 +186,12 @@ buildBazelPackage {
 
         [[ -e mozcdic-ut.txt ]] && rm mozcdic-ut.txt
 
-        dicts=(
-          alt-cannadic
-          edict2
-          jawiki
-          neologd
-          personal-names
-          place-names
-          skk-jisyo
-          sudachidict
+        dictionaries=(
+          ${lib.escapeShellArgs dictionaries}
         )
-
-        for dict in "''${dicts[@]}"; do
-          tar -xf ../../mozcdic-ut-$dict/mozcdic-ut-$dict.txt.tar.bz2
-          cat mozcdic-ut-$dict.txt >>mozcdic-ut.txt
+        for name in "''${dictionaries[@]}"; do
+          tar -xf ../../mozcdic-ut-$name/mozcdic-ut-$name.txt.tar.bz2
+          cat mozcdic-ut-$name.txt >>mozcdic-ut.txt
         done
 
         ruby remove_duplicate_ut_entries.rb mozcdic-ut.txt
