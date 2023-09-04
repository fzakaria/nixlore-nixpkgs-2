From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alephone-apotheosis-x: use fetchEris
Date: Mon, 04 Sep 2023 16:17:35 +0000
Message-ID: <253286.patch.bc86546ee25a@nixpkgs.nixlore.dev>
In-Reply-To: <253286@nixpkgs.nixlore.dev>
References: <253286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253286/commits/bc86546ee25adf905abbc560a6ed851082542d8e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/alephone/apotheosis-x/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/alephone/apotheosis-x/default.nix b/pkgs/games/alephone/apotheosis-x/default.nix
index 16bed9fad97e8..8edcd73c3fa5e 100644
--- a/pkgs/games/alephone/apotheosis-x/default.nix
+++ b/pkgs/games/alephone/apotheosis-x/default.nix
@@ -1,14 +1,16 @@
-{ alephone, requireFile }:
+{ alephone, fetchEris }:
 
 alephone.makeWrapper rec {
   pname = "apotheosis-x";
   version = "1.1";
   desktopName = "Marathon-Apotheosis-X";
 
-  zip = requireFile {
+  zip = fetchEris {
     name = "Apotheosis_X_1.1.zip";
-    url = "https://www.moddb.com/mods/apotheosis-x/downloads";
-    sha256 = "sha256-4Y/RQQeN4VTpig8ZyxUpVHwzN8W8ciTBCkSzND8SMbs=";
+    urn = "urn:eris:B4BDOXNCKXBLVZA5C6MR7YMOFLP5YXN4X7TRVO6N2H6GRM2WZTNTYVKPC4FBMHQHPATPRQWJZVETTN27VWBT23GPEVD262RKPZASE53X3Q";
+    erisStores = [ "coap+tcp://eris.bidstonobservatory.org:5683" ];
+    hash = "sha256-4Y/RQQeN4VTpig8ZyxUpVHwzN8W8ciTBCkSzND8SMbs=";
+    alternateInstructions = "Game-data might be found at https://www.moddb.com/mods/apotheosis-x/downloads/apotheosis-x-v11.";
   };
 
   sourceRoot = "Apotheosis X 1.1";
