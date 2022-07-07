From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add pkgs.callOverlay and pkgs.callOverlays funcitons
Date: Thu, 07 Jul 2022 17:36:43 +0000
Message-ID: <180557.patch.10e0ac7e0a76@nixpkgs.nixlore.dev>
In-Reply-To: <180557@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557/commits/10e0ac7e0a764e64f967d78869671dda37001160
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/default.nix       | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
index 113dcebf8c68..728b7e286e86 100644
--- a/pkgs/pkgs-lib/default.nix
+++ b/pkgs/pkgs-lib/default.nix
@@ -7,5 +7,32 @@
   formats = import ./formats.nix {
     inherit lib pkgs;
   };
+
+  /*
+    Return attribute set of packages from overlay
+
+    Type: callOverlay :: (pkgs -> pkgs -> attrs) -> attrs
+
+    Example:
+      evalOverlay (final: prev: { a = 42; })
+      => { a = 42 }
+  */
+  callOverlay = overlay:
+    let
+      result = overlay (pkgs.extend overlay) pkgs;
+    in
+    result;
+
+  /*
+    Return attribute set of packages from overlays
+
+    Type: callOverlays :: [pkgs -> pkgs -> attrs] -> attrs
+
+    Example:
+      evalOverlays [(final: prev: { a = 42; }) (final: prev: { b = 123; })]
+      => { a = 42; b = 123; }
+  */
+  callOverlays = overlays:
+      pkgs.callOverlay (lib.composeManyExtensions overlays);
 }
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08e69df5d53e..821ef4f75cbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -969,7 +969,7 @@ with pkgs;
   writers = callPackage ../build-support/writers {};
 
   # lib functions depending on pkgs
-  inherit (import ../pkgs-lib { inherit lib pkgs; }) formats;
+  inherit (import ../pkgs-lib { inherit lib pkgs; }) formats callOverlay callOverlays;
 
   testers = callPackage ../build-support/testers {};
 
