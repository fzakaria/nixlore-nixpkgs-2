From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] Revert "freecad: patch for Qt 5.15"
Date: Fri, 02 Apr 2021 16:26:51 +0000
Message-ID: <118337.patch.64ebb54d7e99@nixpkgs.nixlore.dev>
In-Reply-To: <118337@nixpkgs.nixlore.dev>
References: <118337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118337/commits/64ebb54d7e99c5e3dca7ae1a320fab96f6fa7bd5
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 86523524867df69255e30f8898b8daaa33985f7a.
---
 pkgs/applications/graphics/freecad/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index eda555aad5cf..563b3a5486fa 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -18,13 +18,6 @@ in mkDerivation rec {
     sha256 = "1vffvzv3gkndfj2k8ik0afyk9rgngnr4aai5py66qd63qd7kmxch";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/FreeCAD/FreeCAD/commit/b2882c699b1444efadd9faee36855a965ac6a215.patch";
-      sha256 = "sha256:1fs43a5aaqziaa1iicppfjd68kklmk9qrcncxs8hx2dl429z2lzv";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
