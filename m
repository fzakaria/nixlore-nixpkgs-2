From: "JesusMtnez" <jesusmartinez93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: add aarch64-darwin support
Date: Mon, 29 May 2023 04:46:46 +0000
Message-ID: <234732.patch.ad2422ec8141@nixpkgs.nixlore.dev>
In-Reply-To: <234732@nixpkgs.nixlore.dev>
References: <234732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234732/commits/ad2422ec8141e6082207cd65ae7ab17d856b461b
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/joplin-desktop/default.nix           | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
index aa148297c35f..261a7be77923 100644
--- a/pkgs/applications/misc/joplin-desktop/default.nix
+++ b/pkgs/applications/misc/joplin-desktop/default.nix
@@ -8,18 +8,19 @@ let
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
 
-  suffix = {
-    x86_64-linux = "AppImage";
-    x86_64-darwin = "dmg";
-  }.${system} or throwSystem;
+  src = rec {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}.AppImage";
+      sha256 = "sha256-oo3li8w1uem9lyFqwnrZ7Fl1R7Hrd8W+PHcIiaL2/+U=";
+    };
 
-  src = fetchurl {
-    url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}.${suffix}";
-    sha256 = {
-      x86_64-linux = "sha256-oo3li8w1uem9lyFqwnrZ7Fl1R7Hrd8W+PHcIiaL2/+U=";
-      x86_64-darwin = "sha256-xYNp6WW8uPBrfuUgE5LI+1PuQK+vTA11eOtkz2ogpk0=";
-    }.${system} or throwSystem;
-  };
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}.dmg";
+      sha256 = "sha256-xYNp6WW8uPBrfuUgE5LI+1PuQK+vTA11eOtkz2ogpk0=";
+    };
+
+    aarch64-darwin = x86_64-darwin;
+  }.${system} or throwSystem;
 
   appimageContents = appimageTools.extractType2 {
     inherit name src;
@@ -37,7 +38,7 @@ let
     homepage = "https://joplinapp.org";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ hugoreeves ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin"];
   };
 
   linux = appimageTools.wrapType2 rec {
