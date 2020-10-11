From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeApplications.print-manager: add qtquickcontrols2
Date: Sun, 11 Oct 2020 13:06:24 +0000
Message-ID: <100236.patch.afb473ab9a19@nixpkgs.nixlore.dev>
In-Reply-To: <100236@nixpkgs.nixlore.dev>
References: <100236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100236/commits/afb473ab9a1931bbb33995a174120b1288f68c97
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/98536
---
 pkgs/applications/kde/print-manager.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/kde/print-manager.nix b/pkgs/applications/kde/print-manager.nix
index f0501ffadee4..e93e156372ec 100644
--- a/pkgs/applications/kde/print-manager.nix
+++ b/pkgs/applications/kde/print-manager.nix
@@ -4,7 +4,7 @@
   cups, ki18n,
   kconfig, kconfigwidgets, kdbusaddons, kiconthemes, kcmutils, kio,
   knotifications, kwidgetsaddons, kwindowsystem, kitemviews, plasma-framework,
-  qtdeclarative
+  qtdeclarative, qtquickcontrols2
 }:
 
 mkDerivation {
@@ -18,9 +18,7 @@ mkDerivation {
   propagatedBuildInputs = [
     kconfig kconfigwidgets kdbusaddons kiconthemes kcmutils knotifications
     kwidgetsaddons kitemviews kio kwindowsystem plasma-framework qtdeclarative
+    qtquickcontrols2
   ];
   outputs = [ "out" "dev" ];
-  # Fix build with cups deprecations etc.
-  # See: https://github.com/NixOS/nixpkgs/issues/73334
-  NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations -Wno-error=format-security";
 }
