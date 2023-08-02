From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] nimPackages.chroma: 0.2.5 -> 0.2.7
Date: Wed, 02 Aug 2023 14:41:50 +0000
Message-ID: <246800.patch.30740d02fc0a@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/30740d02fc0a8a58b79ff1d17b95669693bf3bef
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/chroma/default.nix           | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/nim-packages/chroma/default.nix b/pkgs/development/nim-packages/chroma/default.nix
index 266cd0645f36..f8f161eef67e 100644
--- a/pkgs/development/nim-packages/chroma/default.nix
+++ b/pkgs/development/nim-packages/chroma/default.nix
@@ -1,7 +1,18 @@
-{ fetchNimble }:
+{ lib, buildNimPackage, fetchFromGitHub }:
 
-fetchNimble {
+buildNimPackage (final: prev: {
   pname = "chroma";
-  version = "0.2.5";
-  hash = "sha256-6lNHpO2aMorgkaPfo6kRcOs9r5R6T/kislVmkeoulw8=";
-}
+  version = "0.2.7";
+  src = fetchFromGitHub {
+    owner = "treeform";
+    repo = "chroma";
+    rev = final.version;
+    hash = "sha256-QSl8n60HO56kJ4BKKe/FjUC/cRNxqL2L56FqPwhmJl4=";
+  };
+  meta = final.src.meta // {
+    description = "Everything you want to do with colors";
+    homepage = "https://github.com/treeform/chroma";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+})
