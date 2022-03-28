From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] formats.javaProperties: Add comment
Date: Mon, 28 Mar 2022 07:14:49 +0000
Message-ID: <166044.patch.9a0739cbe2b3@nixpkgs.nixlore.dev>
In-Reply-To: <166044@nixpkgs.nixlore.dev>
References: <166044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166044/commits/9a0739cbe2b3b56dbc923a36f4e204afba917641
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/java-properties/default.nix | 13 +++++++++----
 pkgs/pkgs-lib/tests/formats.nix                   |  2 ++
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/pkgs-lib/formats/java-properties/default.nix b/pkgs/pkgs-lib/formats/java-properties/default.nix
index e4f42a61f5c8..b63b96d32769 100644
--- a/pkgs/pkgs-lib/formats/java-properties/default.nix
+++ b/pkgs/pkgs-lib/formats/java-properties/default.nix
@@ -1,6 +1,6 @@
 { lib, pkgs }:
 {
-  javaProperties = {}: {
+  javaProperties = { comment ? "Generated with Nix" }: {
     type = lib.types.attrsOf lib.types.str;
 
     generate = name: value:
@@ -76,10 +76,15 @@
 
           inputEncoding = "UTF-8";
 
+          inherit comment;
+
         } ''
-        jq -r --arg hash '#' "$jqCode" "$valuePath" \
-          | iconv --from-code "$inputEncoding" --to-code JAVA \
-          > "$out"
+        (
+          echo "$comment" | while read -r ln; do echo "# $ln"; done
+          echo
+          jq -r --arg hash '#' "$jqCode" "$valuePath" \
+            | iconv --from-code "$inputEncoding" --to-code JAVA \
+        ) > "$out"
       '';
   };
 }
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 71b4a3946a34..1efe9d8686b1 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -179,6 +179,8 @@ in runBuildTests {
       "الجبر" = "أكثر من مجرد أرقام";
     };
     expected = ''
+      # Generated with Nix
+
       1 = 2
       foo = bar
       \u00fctf\ 8 = d\u00fbh
