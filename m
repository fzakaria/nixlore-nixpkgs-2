From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Sat, 16 Oct 2021 13:46:37 +0000
Message-ID: <141879.patch.942b9154467b@nixpkgs.nixlore.dev>
In-Reply-To: <141879@nixpkgs.nixlore.dev>
References: <141879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141879/commits/942b9154467bbb9d3a377aeeffedd0b8c5fdab7e
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ipe/default.nix | 31 +++++++++++-----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
index 459cc7b040b9..c454ed0422d1 100644
--- a/pkgs/applications/graphics/ipe/default.nix
+++ b/pkgs/applications/graphics/ipe/default.nix
@@ -48,26 +48,25 @@ mkDerivation rec {
   URWFONTDIR = "${texlive}/texmf-dist/fonts/type1/urw/";
   LUA_PACKAGE = "lua";
 
-  qtWrapperArgs = [ "--prefix PATH : ${texlive}/bin" ];
+  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ texlive ]}" ];
 
   enableParallelBuilding = true;
 
   desktopItems = [
-    (makeDesktopItem
-      {
-        name = pname;
-        desktopName = "Ipe";
-        genericName = "Drawing editor";
-        comment = "A drawing editor for creating figures in PDF format";
-        exec = "ipe";
-        icon = "ipe";
-        mimeType = "text/xml;application/pdf";
-        categories = "Graphics;Qt;";
-        extraDesktopEntries = {
-          StartupWMClass = "ipe";
-          StartupNotify = "true";
-        };
-      })
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "Ipe";
+      genericName = "Drawing editor";
+      comment = "A drawing editor for creating figures in PDF format";
+      exec = "ipe";
+      icon = "ipe";
+      mimeType = "text/xml;application/pdf";
+      categories = "Graphics;Qt;";
+      extraDesktopEntries = {
+        StartupWMClass = "ipe";
+        StartupNotify = "true";
+      };
+    })
   ];
 
   postInstall = ''
