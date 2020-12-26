From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freecad: patch for Qt 5.15
Date: Sat, 26 Dec 2020 11:23:42 +0000
Message-ID: <107621.patch.9345483b30ff@nixpkgs.nixlore.dev>
In-Reply-To: <107621@nixpkgs.nixlore.dev>
References: <107621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107621/commits/9345483b30ffbe38b1326b6a05d0276f5e3ddcf6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/stable.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/freecad/stable.nix b/pkgs/applications/graphics/freecad/stable.nix
index 657caeca8b3d..ef1a58b41dfe 100644
--- a/pkgs/applications/graphics/freecad/stable.nix
+++ b/pkgs/applications/graphics/freecad/stable.nix
@@ -34,13 +34,18 @@ in mkDerivation rec {
     matplotlib pycollada shiboken2 pyside2 pyside2-tools pivy python boost
   ]);
 
-  # Fix missing app icon on Wayland. Has been upstreamed and should be safe to
-  # remove in versions >= 0.19
   patches = [
+    # Fix missing app icon on Wayland. Has been upstreamed and should be safe to
+    # remove in versions >= 0.19
     (fetchpatch {
       url = "https://github.com/FreeCAD/FreeCAD/commit/c4d2a358ca125d51d059dfd72dcbfba326196dfc.patch";
       sha256 = "0yqc9zrxgi2c2xcidm8wh7a9yznkphqvjqm9742qm5fl20p8gl4h";
     })
+    # Fix build with Qt >= 5.15
+    (fetchpatch {
+      url = "https://github.com/FreeCAD/FreeCAD/commit/b2882c699b1444efadd9faee36855a965ac6a215.patch";
+      sha256 = "sha256:1fs43a5aaqziaa1iicppfjd68kklmk9qrcncxs8hx2dl429z2lzv";
+    })
   ];
 
   cmakeFlags = [
