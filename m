From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webcord-vencord: override electron to use electron_24
Date: Mon, 18 Sep 2023 03:26:17 +0000
Message-ID: <255802.patch.8fd63b1c8c59@nixpkgs.nixlore.dev>
In-Reply-To: <255802@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802/commits/8fd63b1c8c59412d72a0185c2493ae120d13d9aa
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest Webcord update changed to downgrade Electron to version 25,
which unfortunately resulted in a segfault when launching Webcord-Vencord on Wayland.
Therefore, we decided to revert the downgrade for now.
It's possible that this issue will be resolved in Electron version 27
---
 .../webcord/webcord-vencord/default.nix             | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
index 47e067345547..c92539d5ae94 100644
--- a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
@@ -2,9 +2,9 @@
 , substituteAll
 , lib
 , vencord-web-extension
+, electron_24
 }:
-
-webcord.overrideAttrs (old: {
+(webcord.overrideAttrs (old: {
   pname = "webcord-vencord";
 
   patches = (old.patches or [ ]) ++ [
@@ -18,4 +18,11 @@ webcord.overrideAttrs (old: {
     description = "Webcord with Vencord web extension";
     maintainers = with maintainers; [ FlafyDev NotAShelf ];
   };
-})
+})).override {
+  /*
+    Latest Webcord update changed to downgrade Electron to version 25,
+    which unfortunately resulted in a segfault when launching `webcord-vencord` on Wayland.
+    Therefore, we decided to revert the downgrade for now.
+  */
+  electron_25 = electron_24;
+}
