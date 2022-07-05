From: "Woze Parrot" <wozeparrot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyprpaper: patch in commit hash
Date: Tue, 05 Jul 2022 03:49:18 +0000
Message-ID: <180192.patch.70b5ad5eca9f@nixpkgs.nixlore.dev>
In-Reply-To: <180192@nixpkgs.nixlore.dev>
References: <180192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180192/commits/70b5ad5eca9f44ec73fecc2f56837d7a3190e9db
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/hyprpaper/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/wayland/hyprpaper/default.nix b/pkgs/tools/wayland/hyprpaper/default.nix
index 22fe5ff49744..188bf40fead1 100644
--- a/pkgs/tools/wayland/hyprpaper/default.nix
+++ b/pkgs/tools/wayland/hyprpaper/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , cmake
 , pkg-config
-, gitMinimal
 , libjpeg
 , mesa
 , pango
@@ -20,13 +19,11 @@ stdenv.mkDerivation rec {
     owner = "hyprwm";
     repo = pname;
     rev = "e15912e9817d79bb988085c88e313fac5ab60940";
-    leaveDotGit = true;
-    sha256 = "sha256-1P4U6fSaiiUYAvoL8EdFPBbtLh5v/S2RMSuSpbISGFc=";
+    sha256 = "sha256-UZSRcj+CckUDllBtmlIcwA+xXUonpJZl3zC151IV3f0=";
   };
 
   nativeBuildInputs = [
     cmake
-    gitMinimal
     pkg-config
     wayland-scanner
   ];
@@ -39,6 +36,11 @@ stdenv.mkDerivation rec {
     wayland-protocols
   ];
 
+  prePatch = ''
+    substituteInPlace src/main.cpp \
+      --replace GIT_COMMIT_HASH '"${src.rev}"'
+  '';
+
   preConfigure = ''
     make protocols
   '';
@@ -50,7 +52,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://github.com/hyprwm/hyprpaper";
-    description = "A blazing fast wayland wallpaper utility.";
+    description = "A blazing fast wayland wallpaper utility";
     license = licenses.bsd3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ wozeparrot ];
