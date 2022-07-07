From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Improve pkgs.callOverlay performance
Date: Thu, 07 Jul 2022 17:36:44 +0000
Message-ID: <180557.patch.879591cc9236@nixpkgs.nixlore.dev>
In-Reply-To: <180557@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557/commits/879591cc92363d74bce3ad67c4b5f3e69f5aac62
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
index 728b7e286e86..c22d4e07b634 100644
--- a/pkgs/pkgs-lib/default.nix
+++ b/pkgs/pkgs-lib/default.nix
@@ -19,9 +19,12 @@
   */
   callOverlay = overlay:
     let
-      result = overlay (pkgs.extend overlay) pkgs;
+      newPkgs = overlay newPkgs pkgs // {
+        pkgs = newPkgs;
+        callPackage = pkgs.lib.callPackageWith newPkgs;
+      };
     in
-    result;
+    overlay newPkgs pkgs;
 
   /*
     Return attribute set of packages from overlays
@@ -33,6 +36,6 @@
       => { a = 42; b = 123; }
   */
   callOverlays = overlays:
-      pkgs.callOverlay (lib.composeManyExtensions overlays);
+    pkgs.callOverlay (lib.composeManyExtensions overlays);
 }
 
