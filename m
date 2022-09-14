From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imagemagick: add img2pdf to passthru.tests
Date: Wed, 14 Sep 2022 17:32:54 +0000
Message-ID: <191215.patch.571973a46844@nixpkgs.nixlore.dev>
In-Reply-To: <191215@nixpkgs.nixlore.dev>
References: <191215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191215/commits/571973a468441368bcd09132470251c47451bfe8
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ImageMagick/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 256bdc329e2a..dcba7dd537b2 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -30,6 +30,7 @@
 , Foundation
 , testers
 , imagemagick
+, img2pdf
 }:
 
 assert libXtSupport -> libX11Support;
@@ -118,8 +119,10 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  passthru.tests.version =
-    testers.testVersion { package = imagemagick; };
+  passthru.tests = {
+    version = testers.testVersion { package = imagemagick; };
+    inherit img2pdf;
+  };
 
   meta = with lib; {
     homepage = "http://www.imagemagick.org/";
