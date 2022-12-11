From: "js6pak" <kubastaron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin: use jellyfin-ffmpeg
Date: Sun, 11 Dec 2022 21:05:33 +0000
Message-ID: <205680.patch.f8204f0c8803@nixpkgs.nixlore.dev>
In-Reply-To: <205680@nixpkgs.nixlore.dev>
References: <205680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205680/commits/f8204f0c8803922b96d8514f06c08760cf4d7e57
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
index 4848dcba9f06..4f82dcebf9f3 100644
--- a/pkgs/servers/jellyfin/default.nix
+++ b/pkgs/servers/jellyfin/default.nix
@@ -5,7 +5,7 @@
 , stdenv
 , dotnetCorePackages
 , buildDotnetModule
-, ffmpeg
+, jellyfin-ffmpeg
 , fontconfig
 , freetype
 , jellyfin-web
@@ -51,7 +51,7 @@ buildDotnetModule rec {
   executables = [ "jellyfin" ];
   nugetDeps = ./nuget-deps.nix;
   runtimeDeps = [
-    ffmpeg
+    jellyfin-ffmpeg
     fontconfig
     freetype
   ];
@@ -62,7 +62,7 @@ buildDotnetModule rec {
 
   preInstall = ''
     makeWrapperArgs+=(
-      --add-flags "--ffmpeg ${ffmpeg}/bin/ffmpeg"
+      --add-flags "--ffmpeg ${jellyfin-ffmpeg}/bin/ffmpeg"
       --add-flags "--webdir ${jellyfin-web}/share/jellyfin-web"
     )
   '';
