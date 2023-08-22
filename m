From: "Erik Nolf" <enlf@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] - Add hicolor-icon-theme for missing icons.
Date: Tue, 22 Aug 2023 17:58:04 +0000
Message-ID: <250800.patch.6c3de70a1738@nixpkgs.nixlore.dev>
In-Reply-To: <250800@nixpkgs.nixlore.dev>
References: <250800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250800/commits/6c3de70a1738904454ecb5c337883647d7a708cc
X-GitHub-Login: enlf-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/medicine/xmedcon/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
index cc8575d9619b4..ce8e88ca3b59e 100644
--- a/pkgs/applications/science/medicine/xmedcon/default.nix
+++ b/pkgs/applications/science/medicine/xmedcon/default.nix
@@ -7,6 +7,7 @@
 , libpng
 , zlib
 , wrapGAppsHook
+, hicolor-icon-theme
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config wrapGAppsHook ];
 
   shellHook = ''
-    export XDG_DATA_DIRS="$GSETTINGS_SCHEMAS_PATH"
+    export XDG_DATA_DIRS="$GSETTINGS_SCHEMAS_PATH:${hicolor-icon-theme}/share"
   '';
 
   meta = with lib; {
