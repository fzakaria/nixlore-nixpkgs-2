From: "Woze Parrot" <wozeparrot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyprpaper: pass in build information
Date: Tue, 05 Jul 2022 03:49:17 +0000
Message-ID: <180192.patch.d120917a22ed@nixpkgs.nixlore.dev>
In-Reply-To: <180192@nixpkgs.nixlore.dev>
References: <180192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180192/commits/d120917a22edd1ececdcf9d649514bb743ab97a1
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/hyprpaper/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/hyprpaper/default.nix b/pkgs/tools/wayland/hyprpaper/default.nix
index 3c17a52b069b..22fe5ff49744 100644
--- a/pkgs/tools/wayland/hyprpaper/default.nix
+++ b/pkgs/tools/wayland/hyprpaper/default.nix
@@ -3,13 +3,13 @@
 , fetchFromGitHub
 , cmake
 , pkg-config
+, gitMinimal
 , libjpeg
 , mesa
 , pango
 , wayland
 , wayland-protocols
 , wayland-scanner
-, wlroots
 }:
 
 stdenv.mkDerivation rec {
@@ -20,11 +20,13 @@ stdenv.mkDerivation rec {
     owner = "hyprwm";
     repo = pname;
     rev = "e15912e9817d79bb988085c88e313fac5ab60940";
-    sha256 = "sha256-UZSRcj+CckUDllBtmlIcwA+xXUonpJZl3zC151IV3f0=";
+    leaveDotGit = true;
+    sha256 = "sha256-1P4U6fSaiiUYAvoL8EdFPBbtLh5v/S2RMSuSpbISGFc=";
   };
 
   nativeBuildInputs = [
     cmake
+    gitMinimal
     pkg-config
     wayland-scanner
   ];
