From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gprojector: expose javaArgs, copyDesktopItems
Date: Thu, 13 Jan 2022 20:13:42 +0000
Message-ID: <154932.patch.704cb8b35cec@nixpkgs.nixlore.dev>
In-Reply-To: <154932@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932/commits/704cb8b35cec549424f486895e980e1c9124b27e
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/gprojector/default.nix          | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
index 43b92d72bdf8..22db0a58b847 100644
--- a/pkgs/applications/science/astronomy/gprojector/default.nix
+++ b/pkgs/applications/science/astronomy/gprojector/default.nix
@@ -3,7 +3,9 @@
 , fetchzip
 , jre
 , makeDesktopItem
+, copyDesktopItems
 , makeWrapper
+, extraJavaArgs ? "-Xms512M -Xmx2000M"
 }:
 
 stdenv.mkDerivation rec {
@@ -15,17 +17,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-IvGZOYt2d8aWtlAJJzVrwkqOOhaUHUmEDlMeD/0NdwU=";
   };
 
-  desktopItem = makeDesktopItem {
+  desktopItems = [ (makeDesktopItem {
     name = "gprojector";
     exec = "gprojector";
     desktopName = "G.Projector";
     comment = meta.description;
     categories = "Science;";
     extraEntries = "StartupWMClass = gov-nasa-giss-projector-GProjector";
-  };
+  }) ];
 
   buildInputs = [ jre ];
-  nativeBuildInputs = [ makeWrapper desktopItem ];
+  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
 
   dontConfigure = true;
   dontBuild = true;
@@ -35,8 +37,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
     mkdir -p $out/share
     cp -r $src/jars $out/share/java
-    cp -r $desktopItem/share/applications $out/share/applications
-    makeWrapper ${jre}/bin/java $out/bin/gprojector --add-flags "-Xms512M -Xmx2000M -jar $out/share/java/G.Projector.jar"
+    makeWrapper ${jre}/bin/java $out/bin/gprojector --add-flags "-jar $out/share/java/G.Projector.jar" --add-flags "${extraJavaArgs}"
     runHook postInstall
   '';
 
