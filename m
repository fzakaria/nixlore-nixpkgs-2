From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] the-legend-of-edgar: disable fortify flag
Date: Thu, 14 Sep 2023 00:04:11 +0000
Message-ID: <255038.patch.748cac705ce3@nixpkgs.nixlore.dev>
In-Reply-To: <255038@nixpkgs.nixlore.dev>
References: <255038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255038/commits/748cac705ce336ac11b739f6560334264e16b830
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-legend-of-edgar/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/the-legend-of-edgar/default.nix b/pkgs/games/the-legend-of-edgar/default.nix
index 1efc1c13554c..2f457a8628af 100644
--- a/pkgs/games/the-legend-of-edgar/default.nix
+++ b/pkgs/games/the-legend-of-edgar/default.nix
@@ -51,6 +51,9 @@ stdenv.mkDerivation rec {
   preBuild = ''
     export CFLAGS=$(sdl2-config --cflags)
   '';
+  hardeningDisable = [
+    "fortify"
+  ];
 
   meta = with lib; {
     homepage = "https://www.parallelrealities.co.uk/games/edgar";
