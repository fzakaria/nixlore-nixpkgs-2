From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fluffychat: fix encryption
Date: Sat, 08 Apr 2023 13:21:41 +0000
Message-ID: <225286.patch.984e27cd8467@nixpkgs.nixlore.dev>
In-Reply-To: <225286@nixpkgs.nixlore.dev>
References: <225286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225286/commits/984e27cd84672b1c9cbdabc3c88bea1e08acfbcf
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #225283
---
 .../networking/instant-messengers/fluffychat/default.nix    | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index e9b02b9cd385..28ffece57a40 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -8,6 +8,8 @@
 , jsoncpp
 , wrapGAppsHook
 , makeDesktopItem
+, openssl
+, olm
 }:
 
 let
@@ -36,7 +38,6 @@ stdenv.mkDerivation {
     genericName = "Chat with your friends (matrix client)";
     categories = [ "Chat" "Network" "InstantMessaging" ];
   };
-
   buildInputs = [ gtk3 libsecret jsoncpp ];
   nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook imagemagick ];
 
@@ -45,7 +46,8 @@ stdenv.mkDerivation {
     mkdir -p $out/share
     mv * $out/share
 
-    ln -s $out/share/fluffychat $out/bin/fluffychat
+    makeWrapper "$out/share/fluffychat" "$out/bin/fluffychat" \
+      --prefix "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath [ openssl olm ]}"
 
     FAV=$out/share/data/flutter_assets/assets/favicon.png
     ICO=$out/share/icons
