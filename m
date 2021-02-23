From: "Travis Whitton" <travis@sharpspring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maelstrom: fix license and add patch docs
Date: Tue, 23 Feb 2021 22:32:30 +0000
Message-ID: <114179.patch.ece66f3c605d@nixpkgs.nixlore.dev>
In-Reply-To: <114179@nixpkgs.nixlore.dev>
References: <114179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114179/commits/ece66f3c605d7b17e86744df40f6154a5b356dc0
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/maelstrom/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/maelstrom/default.nix b/pkgs/games/maelstrom/default.nix
index 7ca5ed0cf7aa..8f0aeade089f 100644
--- a/pkgs/games/maelstrom/default.nix
+++ b/pkgs/games/maelstrom/default.nix
@@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0dm0m5wd7amrsa8wnrblkv34sq4v4lglc2wfx8klfkdhyhi06s4k";
   };
 
+  # this fixes a typedef compilation error with gcc-3.x
   patches = [ ./fix-compilation.patch ];
 
   buildInputs = [ SDL2 SDL2_net ];
@@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "An arcade-style game resembling Asteroids";
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
     platforms = platforms.all;
     maintainers = with maintainers; [ tmountain ];
   };
