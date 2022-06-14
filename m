From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove missing var
Date: Tue, 14 Jun 2022 15:11:50 +0000
Message-ID: <177655.patch.15297b7c76f3@nixpkgs.nixlore.dev>
In-Reply-To: <177655@nixpkgs.nixlore.dev>
References: <177655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177655/commits/15297b7c76f34aa0c3547fea6786c651f10c6fdd
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/beekeeper-studio/default.nix          | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
index 3c9615754761..5eafb054ece9 100644
--- a/pkgs/development/tools/database/beekeeper-studio/default.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/default.nix
@@ -17,10 +17,11 @@ let
   /*   isArm = true; */
   /* }; */
 in (
-  if stdenvNoCC.isDarwin && stdenvNoCC.hostPlatform.isAarch64 then
-    dmg-aarch64
-  else if stdenvNoCC.isDarwin then
-    dmg-x86_64
+  if stdenvNoCC.isDarwin then
+    /* if stdenvNoCC.hostPlatform.isAarch64 then */
+    /*   dmg-aarch64 */
+    /* else */
+      dmg-x86_64
   else
     appimage
 ).overrideAttrs
