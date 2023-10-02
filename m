From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] new builds support libbacktrace for crashes
Date: Mon, 02 Oct 2023 03:54:42 +0000
Message-ID: <258516.patch.028ec5c1710c@nixpkgs.nixlore.dev>
In-Reply-To: <258516@nixpkgs.nixlore.dev>
References: <258516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258516/commits/028ec5c1710ceabbc1819ba361b9365ec7f714e9
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/duckstation/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
index 3a1b4a6374d8..f1908b4a9ec4 100644
--- a/pkgs/applications/emulators/duckstation/default.nix
+++ b/pkgs/applications/emulators/duckstation/default.nix
@@ -20,6 +20,7 @@
 , wayland
 , wrapQtAppsHook
 , enableWayland ? true
+, libbacktrace
 }:
 
 stdenv.mkDerivation {
@@ -40,6 +41,7 @@ stdenv.mkDerivation {
     pkg-config
     qttools
     wrapQtAppsHook
+    libbacktrace
   ]
   ++ lib.optionals enableWayland [
     extra-cmake-modules
@@ -53,6 +55,7 @@ stdenv.mkDerivation {
     qtbase
     qtsvg
     vulkan-loader
+    libbacktrace
   ]
   ++ lib.optionals enableWayland [
     qtwayland
