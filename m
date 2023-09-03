From: "Erik Nolf" <enlf@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmedcon: add wrapGAppsHook
Date: Sun, 03 Sep 2023 19:52:17 +0000
Message-ID: <253169.patch.511eecaa073d@nixpkgs.nixlore.dev>
In-Reply-To: <253169@nixpkgs.nixlore.dev>
References: <253169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253169/commits/511eecaa073dcff03fa8abb9e96658c3b565d898
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents some crashes on non-GNOME systems.
---
 pkgs/applications/science/medicine/xmedcon/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
index 5a0f3877cdbf4..aaff6bb477238 100644
--- a/pkgs/applications/science/medicine/xmedcon/default.nix
+++ b/pkgs/applications/science/medicine/xmedcon/default.nix
@@ -6,6 +6,7 @@
 , pkg-config
 , libpng
 , zlib
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
 
   meta = with lib; {
     description = "An open source toolkit for medical image conversion ";
