From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] calc: refactor meta
Date: Sun, 23 Apr 2023 23:49:05 +0000
Message-ID: <227895.patch.c90d4ade97e5@nixpkgs.nixlore.dev>
In-Reply-To: <227895@nixpkgs.nixlore.dev>
References: <227895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227895/commits/c90d4ade97e5f3c1eda4c157647307bb4df7b679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/calc/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/math/calc/default.nix b/pkgs/applications/science/math/calc/default.nix
index f81f7074824a..053426d90754 100644
--- a/pkgs/applications/science/math/calc/default.nix
+++ b/pkgs/applications/science/math/calc/default.nix
@@ -39,14 +39,16 @@ stdenv.mkDerivation rec {
     "USE_READLINE=-DUSE_READLINE"
   ];
 
-  meta = with lib; {
-    description = "C-style arbitrary precision calculator";
+  meta = {
     homepage = "http://www.isthe.com/chongo/tech/comp/calc/";
+    description = "C-style arbitrary precision calculator";
+    changelog = "https://github.com/lcn2/calc/blob/v${version}/CHANGES";
     # The licensing situation depends on readline (see section 3 of the LGPL)
     # If linked against readline then GPLv2 otherwise LGPLv2.1
-    changelog = "https://github.com/lcn2/calc/blob/v${version}/CHANGES";
-    license = with licenses; if enableReadline then gpl2Only else lgpl21Only;
-    maintainers = with maintainers; [ matthewbauer ];
-    platforms = platforms.all;
+    license = if enableReadline
+              then lib.licenses.gpl2Only
+              else lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ matthewbauer ];
+    platforms = lib.platforms.all;
   };
 }
