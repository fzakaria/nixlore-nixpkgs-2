From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update default.nix
Date: Tue, 27 Jun 2023 01:02:34 +0000
Message-ID: <240023.patch.3a181b6f9d04@nixpkgs.nixlore.dev>
In-Reply-To: <240023@nixpkgs.nixlore.dev>
References: <240023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240023/commits/3a181b6f9d04234b8e9a21d8447baddd62bd9ef7
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove some redundancies:
..., pkgs, rec
---
 pkgs/games/gdlauncher/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/gdlauncher/default.nix b/pkgs/games/gdlauncher/default.nix
index 7f2ff96832f8..93c832efe1f0 100644
--- a/pkgs/games/gdlauncher/default.nix
+++ b/pkgs/games/gdlauncher/default.nix
@@ -1,17 +1,14 @@
-{ pkgs, lib, ... }:
-let
+{ appimageTools, fetchurl, lib }:
+appimageTools.wrapType2 rec {
   pname = "gdlauncher";
   version = "1.1.30";
   name = "${pname}-${version}";
-  src = pkgs.fetchurl {
+  src = fetchurl {
     url = "https://github.com/gorilla-devs/GDLauncher/releases/download/v${version}/GDLauncher-linux-setup.AppImage";
     hash = "sha256-4cXT3exhoMAK6gW3Cpx1L7cm9Xm0FK912gGcRyLYPwM=";
   };
 
-  appimageContents = pkgs.appimageTools.extractType2 { inherit name src; };
-in
-pkgs.appimageTools.wrapType2 rec {
-  inherit name src;
+  appimageContents = appimageTools.extractType2 { inherit name src; };
 
   extraInstallCommands = ''
     mv $out/bin/${name} $out/bin/${pname}
@@ -24,7 +21,7 @@ pkgs.appimageTools.wrapType2 rec {
     homepage = "https://gdlauncher.com/";
     changelog = "https://github.com/gorilla-devs/GDLauncher/releases/tag/v${version}";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ "PassiveLemon" ];
+    maintainers = with maintainers; [ PassiveLemon ];
     platforms = [ "x86_64-linux" ];
   };
 }
