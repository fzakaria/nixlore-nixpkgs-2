From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] prusa-slicer: Remove unused gtest dependency
Date: Tue, 11 Apr 2023 22:34:52 +0000
Message-ID: <225817.patch.c228f9bbb6f8@nixpkgs.nixlore.dev>
In-Reply-To: <225817@nixpkgs.nixlore.dev>
References: <225817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225817/commits/c228f9bbb6f8f3a82c6f15c694f153dfa4c33bf0
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index c619ac1362fa..c8b72786175d 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -18,7 +18,6 @@
 , glew
 , glib
 , gmp
-, gtest
 , gtk3
 , hicolor-icon-theme
 , ilmbase
@@ -105,10 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libX11
   ] ++ lib.optionals withSystemd [
     systemd
-  ] ++ finalAttrs.nativeCheckInputs;
+  ];
 
   doCheck = true;
-  nativeCheckInputs = [ gtest ];
 
   separateDebugInfo = true;
 
