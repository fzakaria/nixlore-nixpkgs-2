From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpsprune: add media type associations
Date: Thu, 14 Sep 2023 19:27:34 +0000
Message-ID: <255172.patch.6fc07b5594ac@nixpkgs.nixlore.dev>
In-Reply-To: <255172@nixpkgs.nixlore.dev>
References: <255172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255172/commits/6fc07b5594acdcae080570ad0e80325f99e67556
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows selection of GpsPrune in GNOME’s “Open With…” menu.
---
 pkgs/applications/misc/gpsprune/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gpsprune/default.nix b/pkgs/applications/misc/gpsprune/default.nix
index dd76fe87550a..7b59df8fd4cf 100644
--- a/pkgs/applications/misc/gpsprune/default.nix
+++ b/pkgs/applications/misc/gpsprune/default.nix
@@ -17,12 +17,17 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = "gpsprune";
-      exec = "gpsprune";
+      exec = "gpsprune %F";
       icon = "gpsprune";
       desktopName = "GpsPrune";
       genericName = "GPS Data Editor";
       comment = meta.description;
       categories = [ "Education" "Geoscience" ];
+      mimeTypes = [
+        "application/gpx+xml"
+        "application/vnd.google-earth.kml+xml"
+        "application/vnd.google-earth.kmz"
+      ];
     })
   ];
 
