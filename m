From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: use finalAttrs
Date: Sun, 13 Dec 2026 19:29:32 +0000
Message-ID: <601981.patch.301658612a3e@nixpkgs.nixlore.dev>
In-Reply-To: <601981@nixpkgs.nixlore.dev>
References: <601981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601981/commits/301658612a3e0a6f3d9044c923d515eea8527eb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

finalAttrs.contents is cleaner

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 06d32efe859e7bda453c12bf1b37653366bdb8da)
---
 pkgs/by-name/hi/hifile/package.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index a3d8bd29b8a3..f7fedb8b95c1 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -6,25 +6,18 @@
   hash ? "sha256-hQLyYRY3czwGBRszRsYuueOZfCd6j7PinYlbXQRb0Ho=",
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "hifile";
+  inherit version;
 
   src = fetchurl {
-    url = "https://www.hifile.app/files/HiFile-${version}.AppImage";
+    url = "https://www.hifile.app/files/HiFile-${finalAttrs.version}.AppImage";
     inherit hash;
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/HiFile.desktop $out/share/applications/HiFile.desktop
-    install -m 444 -D ${appimageContents}/HiFile.png $out/share/icons/hicolor/256x256/apps/HiFile.png
+    install -m 444 -D ${finalAttrs.contents}/HiFile.desktop $out/share/applications/HiFile.desktop
+    install -m 444 -D ${finalAttrs.contents}/HiFile.png $out/share/icons/hicolor/256x256/apps/HiFile.png
     substituteInPlace $out/share/applications/HiFile.desktop \
       --replace-fail 'Exec=HiFile' 'Exec=hifile'
     echo "StartupWMClass=app.hifile.www.HiFile" >> $out/share/applications/HiFile.desktop
@@ -35,7 +28,7 @@ appimageTools.wrapType2 {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    description = "Dual-pane graphical file manager for Windows, macOS and Linux";
+    description = "Dual-pane graphical file manager";
     longDescription = ''
       HiFile is the next evolution of file managers. Its mission is to increase your productivity whenever you work with files or folders. It aims to be better in every way - more convenient, more versatile, more efficient, more elegant, more customizable, and more fun.
     '';
@@ -48,4 +41,4 @@ appimageTools.wrapType2 {
     mainProgram = "hifile";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
