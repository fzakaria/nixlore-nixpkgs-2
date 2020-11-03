From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] adwaita-qt: Build for all qt versions - in libsForQt5
Date: Tue, 03 Nov 2020 07:16:52 +0000
Message-ID: <102594.patch.97d81439d928@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594/commits/97d81439d9287ec79a7b7d9317caefc60118868e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt5.nix    | 3 ++-
 pkgs/top-level/aliases.nix      | 2 ++
 pkgs/top-level/all-packages.nix | 2 --
 pkgs/top-level/qt5-packages.nix | 2 ++
 4 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
index eabba9ad95f0..5efe76755dc5 100644
--- a/nixos/modules/config/qt5.nix
+++ b/nixos/modules/config/qt5.nix
@@ -9,7 +9,7 @@ let
   isQGnome = cfg.platformTheme == "gnome" && builtins.elem cfg.style ["adwaita" "adwaita-dark"];
   isQtStyle = cfg.platformTheme == "gtk2" && !(builtins.elem cfg.style ["adwaita" "adwaita-dark"]);
 
-  packages = if isQGnome then [ pkgs.qgnomeplatform pkgs.adwaita-qt ]
+  packages = if isQGnome then [ pkgs.qgnomeplatform pkgs.libsForQt5.adwaita-qt ]
     else if isQtStyle then [ pkgs.libsForQt5.qtstyleplugins ]
     else throw "`qt5.platformTheme` ${cfg.platformTheme} and `qt5.style` ${cfg.style} are not compatible.";
 
@@ -30,6 +30,7 @@ in
         example = "gnome";
         relatedPackages = [
           "qgnomeplatform"
+          ["libsForQt5" "adwaita-qt"]
           ["libsForQt5" "qtstyleplugins"]
         ];
         description = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8c59db87b739..d3507111626e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1137,6 +1137,8 @@ mapAliases ({
   ;
   inherit (libsForQt5)
     sddm
+    # Added after https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-720941017
+    adwaita-qt
   ;
 
   # LLVM packages for (integration) testing that should not be used inside Nixpkgs:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ef9a8cc03bf..3b97aff22456 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22011,8 +22011,6 @@ in
 
   adementary-theme = callPackage ../data/themes/adementary { };
 
-  adwaita-qt = libsForQt5.callPackage ../data/themes/adwaita-qt { };
-
   agave = callPackage ../data/fonts/agave { };
 
   aileron = callPackage ../data/fonts/aileron { };
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 4c3518436de8..ceb1a0b8f67e 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -52,6 +52,8 @@ in (kdeFrameworks // plasma5 // plasma5.thirdParty // kdeGear // qt5 // {
 
   ### LIBRARIES
 
+  adwaita-qt = callPackage ../data/themes/adwaita-qt { };
+
   accounts-qt = callPackage ../development/libraries/accounts-qt { };
 
   alkimia = callPackage ../development/libraries/alkimia { };
