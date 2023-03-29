From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] warzone2100: add updateScript
Date: Wed, 29 Mar 2023 13:20:13 +0000
Message-ID: <223750.patch.bf41a131c6ee@nixpkgs.nixlore.dev>
In-Reply-To: <223750@nixpkgs.nixlore.dev>
References: <223750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223750/commits/bf41a131c6ee5612c24213abfc13cba450df3636
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27b7d334e46a1e04871bd06f98591d38efb5df6a)
---
 pkgs/games/warzone2100/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/warzone2100/default.nix b/pkgs/games/warzone2100/default.nix
index 26dfcdcfe77a..74eabcc72088 100644
--- a/pkgs/games/warzone2100/default.nix
+++ b/pkgs/games/warzone2100/default.nix
@@ -31,6 +31,8 @@
 , warzone2100
 , nixosTests
 
+, gitUpdater
+
 , withVideos ? false
 }:
 
@@ -115,6 +117,10 @@ stdenv.mkDerivation rec {
     nixosTest = nixosTests.warzone2100;
   };
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/Warzone2100/warzone2100";
+  };
+
   meta = with lib; {
     description = "A free RTS game, originally developed by Pumpkin Studios";
     longDescription = ''
