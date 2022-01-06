From: "3nt3" <gott@3nt3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterdiscord-installer: 1.0.0-beta -> 1.1.1
Date: Thu, 06 Jan 2022 05:22:47 +0000
Message-ID: <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
In-Reply-To: <153681@nixpkgs.nixlore.dev>
References: <153681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153681/commits/1bb6c04ea2259e7c063370d6124ffd852010b056
X-GitHub-Login: 3nt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: 3nt3 <gott@3nt3.de>
---
 maintainers/maintainer-list.nix                     |  6 ++++++
 pkgs/tools/misc/betterdiscord-installer/default.nix | 10 +++++-----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1a950838ab0c..a3bf9e5f5e77 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3533,6 +3533,12 @@
     github = "ericnorris";
     githubId = 1906605;
   };
+  "3nt3" = {
+    email = "gott@3nt3.de";
+    github = "3nt3";
+    githubId = 39235738;
+    name = "Niels";
+  };
   Enteee = {
     email = "nix@duckpond.ch";
     github = "Enteee";
diff --git a/pkgs/tools/misc/betterdiscord-installer/default.nix b/pkgs/tools/misc/betterdiscord-installer/default.nix
index 1de5b7c4cf69..faffa24a18a9 100644
--- a/pkgs/tools/misc/betterdiscord-installer/default.nix
+++ b/pkgs/tools/misc/betterdiscord-installer/default.nix
@@ -1,12 +1,12 @@
 { appimageTools, lib, fetchurl }:
 let
   pname = "betterdiscord-installer";
-  version = "1.0.0-beta";
+  version = "1.1.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/BetterDiscord/Installer/releases/download/v${version}/Betterdiscord-Linux.AppImage";
-    sha256 = "103acb11qmvjmf6g9lgsfm5jyahfwfdqw0x9w6lmv1hzwbs26dsr";
+    sha256 = "1198fcbd1c966c47c26a0cbfc774131400ef13a67be9faa70d54506610f44b69";
   };
 
   appimageContents = appimageTools.extract { inherit name src; };
@@ -16,8 +16,8 @@ in appimageTools.wrapType2 {
   extraInstallCommands = ''
     mv $out/bin/${name} $out/bin/${pname}
 
-    install -m 444 -D ${appimageContents}/betterdiscord.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/betterdiscord.desktop \
+    install -m 444 -D ${appimageContents}/betterdiscord-installer.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/betterdiscord-installer.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
@@ -26,7 +26,7 @@ in appimageTools.wrapType2 {
     description = "Installer for BetterDiscord";
     homepage = "https://betterdiscord.app";
     license = licenses.mit;
-    maintainers = [ maintainers.ivar ];
+    maintainers = [ maintainers.ivar maintainers["3nt3"] ];
     platforms = [ "x86_64-linux" ];
   };
 }
