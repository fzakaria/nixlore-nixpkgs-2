From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lens: 4.2.4 -> 5.1.3
Date: Thu, 26 Aug 2021 14:40:51 +0000
Message-ID: <135803.patch.deabb57e15ca@nixpkgs.nixlore.dev>
In-Reply-To: <135803@nixpkgs.nixlore.dev>
References: <135803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135803/commits/deabb57e15cad652f255526a22b906d299231bf3
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lens does no longer ships its AppImages via GitHub. The new URL also
contains some more detailed build tag, indicating a date.
---
 .../networking/cluster/lens/default.nix           | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/lens/default.nix b/pkgs/applications/networking/cluster/lens/default.nix
index e6af0146ca5a..6e04391d7a8a 100644
--- a/pkgs/applications/networking/cluster/lens/default.nix
+++ b/pkgs/applications/networking/cluster/lens/default.nix
@@ -2,12 +2,13 @@
 
 let
   pname = "lens";
-  version = "4.2.4";
+  version = "5.1.3";
+  build = "${version}-latest.20210722.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://github.com/lensapp/lens/releases/download/v${version}/Lens-${version}.x86_64.AppImage";
-    sha256 = "0fzhv8brwwl1ihx6jqq4pi77489hr6f9hpppqq3n8d2imjsqgvlw";
+    url = "https://api.k8slens.dev/binaries/Lens-${build}.x86_64.AppImage";
+    sha256 = "1iwwyqpn1x1m8n22f99snlhcbcr65i4przx697hlbpmnm40dw7q9";
     name="${pname}.AppImage";
   };
 
@@ -22,12 +23,12 @@ in appimageTools.wrapType2 {
     ''
       mv $out/bin/${name} $out/bin/${pname}
 
-      install -m 444 -D ${appimageContents}/kontena-lens.desktop $out/share/applications/${pname}.desktop
-      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/kontena-lens.png \
-        $out/share/icons/hicolor/512x512/apps/${pname}.png
+      install -m 444 -D ${appimageContents}/lens.desktop $out/share/applications/${pname}.desktop
+      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/lens.png \
+         $out/share/icons/hicolor/512x512/apps/${pname}.png
 
       substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace 'Icon=kontena-lens' 'Icon=${pname}' \
+        --replace 'Icon=lens' 'Icon=${pname}' \
         --replace 'Exec=AppRun' 'Exec=${pname}'
     '';
 
