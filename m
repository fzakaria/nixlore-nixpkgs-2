From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgnomeplatform: fix qt5 build
Date: Wed, 11 Jan 2023 00:24:19 +0000
Message-ID: <210133.patch.15e2b2e3f0cc@nixpkgs.nixlore.dev>
In-Reply-To: <210133@nixpkgs.nixlore.dev>
References: <210133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210133/commits/15e2b2e3f0ccc8b70e00eb1e674e10a3171b25eb
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qgnomeplatform/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
index 12a41104cfd3..b32414f855d0 100644
--- a/pkgs/development/libraries/qgnomeplatform/default.nix
+++ b/pkgs/development/libraries/qgnomeplatform/default.nix
@@ -44,11 +44,11 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     qtbase
+    qtwayland
   ] ++ lib.optionals (!useQt6) [
     adwaita-qt
   ] ++ lib.optionals useQt6 [
     adwaita-qt6
-    qtwayland
   ];
 
   # Qt setup hook complains about missing `wrapQtAppsHook` otherwise.
