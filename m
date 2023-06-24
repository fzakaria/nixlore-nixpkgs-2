From: "Vladimir Serov" <me@cab404.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperwm: 44.0.0-beta1 -> 44.3.0; enable updater
Date: Sat, 24 Jun 2023 18:23:50 +0000
Message-ID: <239625.patch.ef458de8571e@nixpkgs.nixlore.dev>
In-Reply-To: <239625@nixpkgs.nixlore.dev>
References: <239625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239625/commits/ef458de8571ed290d95d309e90bdd7ff4adfd623
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/desktops/gnome/extensions/paperwm/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/paperwm/default.nix b/pkgs/desktops/gnome/extensions/paperwm/default.nix
index c3b41ca3cace..7404b90082a1 100644
--- a/pkgs/desktops/gnome/extensions/paperwm/default.nix
+++ b/pkgs/desktops/gnome/extensions/paperwm/default.nix
@@ -1,17 +1,18 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, gitUpdater
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell-extension-paperwm";
-  version = "44.0.0-beta.1";
+  version = "44.3.0";
 
   src = fetchFromGitHub {
     owner = "paperwm";
     repo = "PaperWM";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YRIaSD22bvzXo/wla178GeXIhvIwW6xLacjAQDC2P40=";
+    hash = "sha256-zVxsfoIMTBhd2eXI+mP3FWe68UGiCIh+5RsXBKk16jE=";
   };
 
   dontConfigure = true;
@@ -26,12 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater { url = finalAttrs.meta.homepage; };
+
   meta = {
     homepage = "https://github.com/paperwm/PaperWM";
     description = "Tiled scrollable window management for Gnome Shell";
     changelog = "https://github.com/paperwm/PaperWM/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ hedning AndersonTorres ];
+    maintainers = with lib.maintainers; [ hedning AndersonTorres cab404 ];
     platforms = lib.platforms.all;
   };
 
