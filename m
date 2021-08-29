From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediathekview: use Java 15 runtime
Date: Sun, 29 Aug 2021 07:27:09 +0000
Message-ID: <136084.patch.533ab9aa4e8e@nixpkgs.nixlore.dev>
In-Reply-To: <136084@nixpkgs.nixlore.dev>
References: <136084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136084/commits/533ab9aa4e8ee2658a95c690c973c41c7a384c03
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary distribution of MediathekView 13.7.1 is build against Java 15
and doesn't work with newer or older runtimes.

I.e. see https://github.com/mediathekview/MediathekView/issues/610
---
 pkgs/applications/video/mediathekview/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix                   | 2 +-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
index 2005a949a5c4..c7f90324f113 100644
--- a/pkgs/applications/video/mediathekview/default.nix
+++ b/pkgs/applications/video/mediathekview/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/{bin,lib}
 
     install -m644 MediathekView.jar $out/lib
@@ -23,12 +25,14 @@ stdenv.mkDerivation rec {
 
     makeWrapper ${jre}/bin/java $out/bin/MediathekView_ipv4 \
       --add-flags "-Xmx1G --enable-preview -Djava.net.preferIPv4Stack=true -jar $out/lib/MediathekView.jar"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
     description = "Offers access to the Mediathek of different tv stations (ARD, ZDF, Arte, etc.)";
     homepage = "https://mediathekview.de/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ moredread ];
     platforms = platforms.all;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9103b68b6a4..953a420ac204 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24994,7 +24994,7 @@ in
 
   mediainfo-gui = callPackage ../applications/misc/mediainfo-gui { };
 
-  mediathekview = callPackage ../applications/video/mediathekview { };
+  mediathekview = callPackage ../applications/video/mediathekview { jre = adoptopenjdk-hotspot-bin-15; };
 
   megapixels = callPackage ../applications/graphics/megapixels { };
 
