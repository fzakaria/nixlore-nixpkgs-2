From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multimc: rectify meta.license
Date: Fri, 22 Jan 2021 20:50:21 +0000
Message-ID: <110539.patch.91f82e5fc834@nixpkgs.nixlore.dev>
In-Reply-To: <110539@nixpkgs.nixlore.dev>
References: <110539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110539/commits/91f82e5fc8347a31f4debddff4382f591fd0da6c
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/multimc/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index 81fc1b98f366..5ae9b78818e3 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -33,7 +33,16 @@ in mkDerivation rec {
       Allows you to have multiple, separate instances of Minecraft (each with their own mods, texture packs, saves, etc) and helps you manage them and their associated options with a simple interface.
     '';
     platforms = platforms.linux;
-    license = licenses.lgpl21Plus;
+    license = with licenses; [
+      # Per COPYING.md in the MultiMC source tree
+      asl20
+      lgpl21Plus
+      lgpl3Plus
+      bsd3
+      isc
+      mit
+      ofl
+    ];
     maintainers = with maintainers; [ cleverca22 starcraft66 ];
   };
 }
