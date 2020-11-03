From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qgnomeplatform: Move to libsForQt5* sets.
Date: Tue, 03 Nov 2020 07:16:53 +0000
Message-ID: <102594.patch.a137a81cea11@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594/commits/a137a81cea11c3d419be836265a8c436befaabbd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make pantheon module use the attribute without relying on the
alias.
---
 nixos/modules/config/qt5.nix                             | 4 ++--
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 2 +-
 pkgs/top-level/aliases.nix                               | 1 +
 pkgs/top-level/all-packages.nix                          | 2 --
 pkgs/top-level/qt5-packages.nix                          | 2 ++
 5 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
index 5efe76755dc5..b16109260bd7 100644
--- a/nixos/modules/config/qt5.nix
+++ b/nixos/modules/config/qt5.nix
@@ -9,7 +9,7 @@ let
   isQGnome = cfg.platformTheme == "gnome" && builtins.elem cfg.style ["adwaita" "adwaita-dark"];
   isQtStyle = cfg.platformTheme == "gtk2" && !(builtins.elem cfg.style ["adwaita" "adwaita-dark"]);
 
-  packages = if isQGnome then [ pkgs.qgnomeplatform pkgs.libsForQt5.adwaita-qt ]
+  packages = if isQGnome then [ pkgs.libsForQt5.qgnomeplatform pkgs.libsForQt5.adwaita-qt ]
     else if isQtStyle then [ pkgs.libsForQt5.qtstyleplugins ]
     else throw "`qt5.platformTheme` ${cfg.platformTheme} and `qt5.style` ${cfg.style} are not compatible.";
 
@@ -29,7 +29,7 @@ in
         ];
         example = "gnome";
         relatedPackages = [
-          "qgnomeplatform"
+          ["libsForQt5" "qgnomeplatform"]
           ["libsForQt5" "adwaita-qt"]
           ["libsForQt5" "qtstyleplugins"]
         ];
diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index e492073b80ff..b85fb43fdc98 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -182,7 +182,7 @@ in
         hicolor-icon-theme
         lightlocker
         onboard
-        qgnomeplatform
+        libsForQt5.qgnomeplatform
         shared-mime-info
         sound-theme-freedesktop
         xdg-user-dirs
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d3507111626e..f45a7c183037 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1139,6 +1139,7 @@ mapAliases ({
     sddm
     # Added after https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-720941017
     adwaita-qt
+    qgnomeplatform
   ;
 
   # LLVM packages for (integration) testing that should not be used inside Nixpkgs:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b97aff22456..62337433f34c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18188,8 +18188,6 @@ in
 
   qrupdate = callPackage ../development/libraries/qrupdate { };
 
-  qgnomeplatform =  libsForQt514.callPackage ../development/libraries/qgnomeplatform { };
-
   randomx = callPackage ../development/libraries/randomx { };
 
   retro-gtk = callPackage ../development/libraries/retro-gtk { };
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index ceb1a0b8f67e..389280d6090d 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -166,6 +166,8 @@ in (kdeFrameworks // plasma5 // plasma5.thirdParty // kdeGear // qt5 // {
 
   qcsxcad = callPackage ../development/libraries/science/electronics/qcsxcad { };
 
+  qgnomeplatform =  callPackage ../development/libraries/qgnomeplatform { };
+
   qmltermwidget = callPackage ../development/libraries/qmltermwidget {
     inherit (pkgs.darwin.apple_sdk.libs) utmp;
   };
