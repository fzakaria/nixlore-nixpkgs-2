From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nordzy-icon-theme: etc
Date: Sun, 12 Dec 2021 23:18:17 +0000
Message-ID: <150488.patch.e0bc5ad7d939@nixpkgs.nixlore.dev>
In-Reply-To: <150488@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488/commits/e0bc5ad7d9391e136e86e5a9f57991f6cfd934c4
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed unnecessary input. Set platforms to linux only. Using gtk3 again and making sure the cache is not removed.
---
 pkgs/data/icons/nordzy-icon-theme/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
index 13c8d154f88f..cf87bb01cc11 100644
--- a/pkgs/data/icons/nordzy-icon-theme/default.nix
+++ b/pkgs/data/icons/nordzy-icon-theme/default.nix
@@ -1,7 +1,6 @@
 { stdenvNoCC
 , fetchFromGitHub
 , lib
-, bash
 , gtk3
 , nordzy-theme-name ? "Nordzy"
 , nordzy-themes ? [ "all" ] # Override this to only install selected themes
@@ -21,14 +20,17 @@ stdenvNoCC.mkDerivation {
     sha256 = "Jqn5CF80xlYJ7H4qI1VEj91vcKPPoMXP5+sPs0ksiC4=";
   };
 
-  # In the post patch phase we should fir st make sure to patch shebangs.
-  # We can also remove the gtk-update-icon-cache since the cache will later be built by the system.
+  # In the post patch phase we should first make sure to patch shebangs.
   postPatch = ''
     patchShebangs install.sh
-    substituteInPlace install.sh \
-      --replace "gtk-update-icon-cache" "#"
   '';
 
+  nativeBuildInputs = [
+    gtk3
+  ];
+
+  dontDropIconThemeCache = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -46,7 +48,7 @@ stdenvNoCC.mkDerivation {
     description = "A free and open source icon theme using the Nord color palette and based on WhiteSur and Numix Icon Theme";
     homepage = "https://github.com/alvatip/Nordzy-icon";
     license = licenses.gpl3;
-    platforms = platforms.all;
+    platforms = platforms.linux;
     maintainers = with maintainers; [
       alexnortung
     ];
