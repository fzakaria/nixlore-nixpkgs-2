From: "Mostly Void" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Tue, 09 Aug 2022 15:35:39 +0000
Message-ID: <185804.patch.7d7bb6351e7f@nixpkgs.nixlore.dev>
In-Reply-To: <185804@nixpkgs.nixlore.dev>
References: <185804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185804/commits/7d7bb6351e7f43bfb82194981881b211edb5e717
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zendo <linzway@qq.com>
---
 pkgs/tools/networking/motrix/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/motrix/default.nix b/pkgs/tools/networking/motrix/default.nix
index 0ca764fa5259..2c6450b67554 100644
--- a/pkgs/tools/networking/motrix/default.nix
+++ b/pkgs/tools/networking/motrix/default.nix
@@ -1,7 +1,6 @@
 { lib
 , appimageTools
 , fetchurl
-, makeDesktopItem
 }:
 let
   pname = "motrix";
@@ -13,7 +12,7 @@ let
   };
 
   appimageContents = appimageTools.extractType2 {
-    inherit pname src;
+    inherit pname version src;
   };
 in
 appimageTools.wrapType2 rec {
@@ -23,12 +22,15 @@ appimageTools.wrapType2 rec {
     mv $out/bin/${pname}-${version} $out/bin/${pname}
     install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
     cp -r ${appimageContents}/usr/share/icons $out/share
+  substituteInPlace $out/share/applications/${pname}.desktop \
+    --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
 
   meta = with lib; {
     description = "A full-featured download manager";
     homepage = "https://motrix.app";
     license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ dit7ya ];
   };
 }
