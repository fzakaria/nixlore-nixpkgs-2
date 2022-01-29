From: "jakobneufeld" <jakob.n.neufeld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuclear: 0.6.6 -> 0.6.17
Date: Sat, 29 Jan 2022 09:14:05 +0000
Message-ID: <157251.patch.4b81d31b4e98@nixpkgs.nixlore.dev>
In-Reply-To: <157251@nixpkgs.nixlore.dev>
References: <157251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157251/commits/4b81d31b4e9826da38f063becb7d30e3c17af7c0
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nuclear: 0.6.6 -> 0.6.17
---
 pkgs/applications/audio/nuclear/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
index e107f44cf6f1..abc402943c55 100644
--- a/pkgs/applications/audio/nuclear/default.nix
+++ b/pkgs/applications/audio/nuclear/default.nix
@@ -1,18 +1,17 @@
 { appimageTools, lib, fetchurl }:
 let
   pname = "nuclear";
-  version = "0.6.6";
+  version = "0.6.17";
   name = "${pname}-v${version}";
 
   src = fetchurl {
     url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${name}.AppImage";
-    sha256 = "0c1335m76fv0wfbk07s8r6ln7zbmlqd66052gqfisakl8a1aafl6";
+    sha256 = "M5nTsAUMItFDb1wd9mGDAnj+PgHMYMYiMtvtlc3GqVk=";
   };
 
   appimageContents = appimageTools.extract { inherit name src; };
 in appimageTools.wrapType2 {
   inherit name src;
-
   extraInstallCommands = ''
     mv $out/bin/${name} $out/bin/${pname}
 
@@ -21,7 +20,7 @@ in appimageTools.wrapType2 {
       --replace 'Exec=AppRun' 'Exec=${pname}'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
-
+  extraPkgs = pkgs: with pkgs; [ wrapGAppsHook ];
   meta = with lib; {
     description = "Streaming music player that finds free music for you";
     homepage = "https://nuclear.js.org/";
