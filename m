From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/54] plasma5Packages.plasma-remotecontrollers: depend on wayland-scanner
Date: Mon, 06 Feb 2023 10:16:21 +0000
Message-ID: <214906.patch.8a5862be27ee@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906/commits/8a5862be27ee81e4826b9bc97c5fe48ef6c1df5d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, wayland-scanner would be picked up from the wayland in
buildInputs, which isn't cross-friendly and will stop working when we
split wayland-scanner into a separate package.
---
 pkgs/desktops/plasma-5/plasma-remotecontrollers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/plasma-remotecontrollers.nix b/pkgs/desktops/plasma-5/plasma-remotecontrollers.nix
index be1c6ff42eff..46f52a6635af 100644
--- a/pkgs/desktops/plasma-5/plasma-remotecontrollers.nix
+++ b/pkgs/desktops/plasma-5/plasma-remotecontrollers.nix
@@ -11,6 +11,7 @@
 , kscreenlocker
 , kwindowsystem
 , wayland
+, wayland-scanner
 , pkg-config
 , libcec
 , libcec_platform
@@ -20,7 +21,7 @@
 }:
 mkDerivation {
   pname = "plasma-remotecontrollers";
-  nativeBuildInputs = [ extra-cmake-modules pkg-config ];
+  nativeBuildInputs = [ extra-cmake-modules pkg-config wayland-scanner ];
   buildInputs = [
     kconfig
     knotifications
