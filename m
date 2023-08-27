From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] remnote: add DesktopItem
Date: Sun, 27 Aug 2023 13:20:38 +0000
Message-ID: <251774.patch.2d1b2a26ad51@nixpkgs.nixlore.dev>
In-Reply-To: <251774@nixpkgs.nixlore.dev>
References: <251774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251774/commits/2d1b2a26ad51687dbfd9687488e69948a7441784
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index 86f9e89a6fdcb..eb368b134c74b 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, appimageTools }:
+{ lib, stdenv, fetchurl, appimageTools, makeDesktopItem }:
 
 stdenv.mkDerivation rec {
   pname = "remnote";
@@ -14,6 +14,16 @@ stdenv.mkDerivation rec {
     url = "https://www.remnote.io/icon.png";
     sha256 = "sha256-r5D7fNefKPdjtmV7f/88Gn3tqeEG8LGuD4nHI/sCk94=";
   };
+  desktopItem = makeDesktopItem {
+    type = "Application";
+    name = "remnote";
+    desktopName = "RemNote";
+    comment = "Spaced Repetition";
+    icon = "remnote";
+    exec = "remnote %u";
+    categories = [ "Office" ];
+    mimeTypes = [ "x-scheme-handler/remnote" "x-scheme-handler/rn" ];
+  };
 
   meta = with lib; {
     description = "A note-taking application focused on learning and productivity";
