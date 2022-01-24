From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] plexamp: add graphical test
Date: Mon, 24 Jan 2022 21:38:19 +0000
Message-ID: <156613.patch.1f236ca24633@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/1f236ca2463382bd0208baeb4648912c6c4ab8bd
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index c4c53de90f17..130d610eede4 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, appimageTools, pkgs }:
+{ lib, fetchurl, appimageTools, pkgs, testGraphical }:
 
 let
   pname = "plexamp";
@@ -6,14 +6,15 @@ let
 
   src = fetchurl {
     url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
-    name="${pname}-${version}.AppImage";
+    name = "${pname}-${version}.AppImage";
     sha512 = "uassNLdCXx3WLarUMJNhU8fbXugG7yTLMQacPAszLoRdmbMwcN6wT7ED26VhlNVhY3xr02GjZSDw4/LADZWqKw==";
   };
 
   appimageContents = appimageTools.extractType2 {
     inherit pname version src;
   };
-in appimageTools.wrapType2 {
+in
+let self = appimageTools.wrapType2 {
   inherit pname version src;
 
   multiPkgs = null; # no 32bit needed
@@ -29,6 +30,12 @@ in appimageTools.wrapType2 {
   '';
 
   passthru.updateScript = ./update-plexamp.sh;
+  passthru.tests = {
+    graphical = testGraphical {
+      package = self;
+      expectedText = "Welcome to Plexamp";
+    };
+  };
 
   meta = with lib; {
     description = "A beautiful Plex music player for audiophiles, curators, and hipsters";
@@ -38,4 +45,5 @@ in appimageTools.wrapType2 {
     maintainers = with maintainers; [ killercup synthetica ];
     platforms = [ "x86_64-linux" ];
   };
-}
+};
+in self
