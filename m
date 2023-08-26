From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remnote: Add desktop item
Date: Sat, 26 Aug 2023 08:14:43 +0000
Message-ID: <251546.patch.4cad82b11f36@nixpkgs.nixlore.dev>
In-Reply-To: <251546@nixpkgs.nixlore.dev>
References: <251546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251546/commits/4cad82b11f360caaca463eee51fc556ab98b86f5
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index d5101cbb50a06..d146e7613ae90 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, appimageTools }:
+{ lib, fetchurl, appimageTools, makeDesktopItem }:
 
 appimageTools.wrapType2 rec {
   pname = "remnote";
@@ -11,6 +11,16 @@ appimageTools.wrapType2 rec {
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
