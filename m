From: "Shady Alfred" <shadyalfred98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix to apply the selected flavour and accent
Date: Thu, 05 Oct 2023 16:20:43 +0000
Message-ID: <259213.patch.d55ae4e30578@nixpkgs.nixlore.dev>
In-Reply-To: <259213@nixpkgs.nixlore.dev>
References: <259213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259213/commits/d55ae4e30578d9254cc48fdf327233a9df52ffeb
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell script checks for strings that start with an uppercase letter https://github.com/catppuccin/kde/blob/main/install.sh#L39C10-L39C10
---
 pkgs/data/themes/catppuccin-kde/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
index 9ce72c9b2ef8..c097547cc15c 100644
--- a/pkgs/data/themes/catppuccin-kde/default.nix
+++ b/pkgs/data/themes/catppuccin-kde/default.nix
@@ -1,14 +1,14 @@
 { lib
 , stdenvNoCC
 , fetchFromGitHub
-, flavour ? [ "frappe" ]
-, accents ? [ "blue" ]
+, flavour ? [ "Frappe" ]
+, accents ? [ "Blue" ]
 , winDecStyles ? [ "modern" ]
 }:
 
 let
-  validFlavours = [ "mocha" "macchiato" "frappe" "latte" ];
-  validAccents = [ "rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach" "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender" ];
+  validFlavours = [ "Mocha" "Macchiato" "Frappe" "Latte" ];
+  validAccents = [ "Rosewater" "Flamingo" "Pink" "Mauve" "Red" "Maroon" "Peach" "Yellow" "Green" "Teal" "Sky" "Sapphire" "Blue" "Lavender" ];
   validWinDecStyles = [ "modern" "classic" ];
 
   installScript = ./install.sh;
