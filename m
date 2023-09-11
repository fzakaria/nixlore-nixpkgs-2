From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] the-legend-of-edgar: disable fortify flag
Date: Mon, 11 Sep 2023 16:59:51 +0000
Message-ID: <254584.patch.4e8e9c0ea80c@nixpkgs.nixlore.dev>
In-Reply-To: <254584@nixpkgs.nixlore.dev>
References: <254584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254584/commits/4e8e9c0ea80cd3b61f64c0614a3a41fb427c45aa
X-GitHub-Login: AndersonTorres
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
