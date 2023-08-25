From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Added desktopItem
Date: Fri, 25 Aug 2023 21:50:53 +0000
Message-ID: <251459.patch.08383b33c53f@nixpkgs.nixlore.dev>
In-Reply-To: <251459@nixpkgs.nixlore.dev>
References: <251459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251459/commits/08383b33c53f933d2e624d70dfceec81359d287b
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index cb876eb508c9b..d0ee454a9ce96 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, appimageTools }:
+{ lib, fetchurl, appimageTools, mkDesktopItem }:
 
 appimageTools.wrapType2 rec {
   pname = "remnote";
@@ -11,6 +11,16 @@ appimageTools.wrapType2 rec {
     url = "https://www.remnote.io/remnote.png";
     sha256 = "sha256-BylzKYH4Kk4N6AI1FrvOtpZEpRSUqBy3zuHh+XMjhA4=";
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
