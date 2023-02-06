From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/54] plasma5Packages.xdg-desktop-portal-kde: depend on wayland-scanner
Date: Mon, 06 Feb 2023 10:16:23 +0000
Message-ID: <214906.patch.75ea55bdfe5f@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906/commits/75ea55bdfe5ff3c0da716df76b5b75ad04d7bd85
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, wayland-scanner would be picked up from the wayland in
buildInputs, which isn't cross-friendly and will stop working when we
split wayland-scanner into a separate package.
---
 pkgs/desktops/plasma-5/xdg-desktop-portal-kde.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/xdg-desktop-portal-kde.nix b/pkgs/desktops/plasma-5/xdg-desktop-portal-kde.nix
index cbda6124a319..e5822cb89803 100644
--- a/pkgs/desktops/plasma-5/xdg-desktop-portal-kde.nix
+++ b/pkgs/desktops/plasma-5/xdg-desktop-portal-kde.nix
@@ -2,6 +2,7 @@
 , extra-cmake-modules
 , gettext
 , kdoctools
+, wayland-scanner
 , cups
 , libepoxy
 , mesa
@@ -25,7 +26,7 @@
 
 mkDerivation {
   pname = "xdg-desktop-portal-kde";
-  nativeBuildInputs = [ extra-cmake-modules gettext kdoctools ];
+  nativeBuildInputs = [ extra-cmake-modules gettext kdoctools wayland-scanner ];
   buildInputs = [
     cups
     libepoxy
