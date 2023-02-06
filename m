From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/54] deepin.dwayland: depend on wayland-scanner
Date: Mon, 06 Feb 2023 10:15:55 +0000
Message-ID: <214906.patch.4eb2f9c1ce97@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906/commits/4eb2f9c1ce974220323e719f33f693428a0d5580
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, wayland-scanner would be picked up from the wayland in
buildInputs, which isn't cross-friendly and will stop working when we
split wayland-scanner into a separate package.
---
 pkgs/desktops/deepin/library/dwayland/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/deepin/library/dwayland/default.nix b/pkgs/desktops/deepin/library/dwayland/default.nix
index 7de7292a4a05..8edf79d365bb 100644
--- a/pkgs/desktops/deepin/library/dwayland/default.nix
+++ b/pkgs/desktops/deepin/library/dwayland/default.nix
@@ -6,6 +6,7 @@
 , qtwayland
 , wayland
 , wayland-protocols
+, wayland-scanner
 , extra-cmake-modules
 , deepin-wayland-protocols
 , qttools
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
     cmake
     extra-cmake-modules
     qttools
+    wayland-scanner
   ];
 
   buildInputs = [
