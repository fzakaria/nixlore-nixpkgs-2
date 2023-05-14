From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fluffychat: add zenity (fix #229879)
Date: Sun, 14 May 2023 15:13:22 +0000
Message-ID: <231861.patch.2386b444c747@nixpkgs.nixlore.dev>
In-Reply-To: <231861@nixpkgs.nixlore.dev>
References: <231861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231861/commits/2386b444c74738f141920eb4350a28114cb6e6eb
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/fluffychat/default.nix      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index e9f8eee81687..2a8ebf35c873 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -3,6 +3,7 @@
 , imagemagick
 , flutter37
 , makeDesktopItem
+, gnome
 }:
 
 flutter37.buildFlutterApplication rec {
@@ -27,8 +28,9 @@ flutter37.buildFlutterApplication rec {
     genericName = "Chat with your friends (matrix client)";
     categories = [ "Chat" "Network" "InstantMessaging" ];
   };
-  nativeBuildInputs = [ imagemagick ];
 
+  nativeBuildInputs = [ imagemagick ];
+  extraWrapProgramArgs = "--prefix PATH : ${gnome.zenity}/bin";
   postInstall = ''
     FAV=$out/app/data/flutter_assets/assets/favicon.png
     ICO=$out/share/icons
