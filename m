From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gprojector: style, phases
Date: Thu, 13 Jan 2022 20:13:41 +0000
Message-ID: <154932.patch.47ad223b24d7@nixpkgs.nixlore.dev>
In-Reply-To: <154932@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932/commits/47ad223b24d7de764a4956c74e54266bab4a3824
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gprojector/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
index 446e4d6d3c1b..43b92d72bdf8 100644
--- a/pkgs/applications/science/astronomy/gprojector/default.nix
+++ b/pkgs/applications/science/astronomy/gprojector/default.nix
@@ -4,7 +4,6 @@
 , jre
 , makeDesktopItem
 , makeWrapper
-, ...
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +27,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ jre ];
   nativeBuildInputs = [ makeWrapper desktopItem ];
 
-  phases = [ "installPhase" ];
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
 
   installPhase = ''
     runHook preInstall
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "G.Projector transforms an input map image into any of about 200 global and regional map projections.";
+    description = "G.Projector transforms an input map image into any of about 200 global and regional map projections";
     homepage = "https://www.giss.nasa.gov/tools/gprojector/";
     maintainers = with lib.maintainers; [ alyaeanyx ];
     license = lib.licenses.unfree;
