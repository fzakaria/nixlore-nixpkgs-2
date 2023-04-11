From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] super-slicer: Remove old workaround
Date: Tue, 11 Apr 2023 22:34:48 +0000
Message-ID: <225817.patch.bdd9b4d22683@nixpkgs.nixlore.dev>
In-Reply-To: <225817@nixpkgs.nixlore.dev>
References: <225817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225817/commits/bdd9b4d22683d39dea6d3eb3013c8b2d5b06916b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/super-slicer.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
index 5d2a74e83a73..5194299dd354 100644
--- a/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
@@ -63,11 +63,6 @@ let
     postInstall = null;
     separateDebugInfo = true;
 
-    # See https://github.com/supermerill/SuperSlicer/issues/432
-    cmakeFlags = super.cmakeFlags ++ [
-      "-DSLIC3R_BUILD_TESTS=0"
-    ];
-
     buildInputs = super.buildInputs ++ [
       libspnav
     ];
