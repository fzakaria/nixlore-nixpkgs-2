From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/qt: Make it possible to unset QT_STYLE_OVERRIDE
Date: Mon, 24 Jul 2023 10:22:30 +0000
Message-ID: <245166.patch.a62b9c5db6bc@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166/commits/a62b9c5db6bc0be0f1877e66d4be34f02be52bd9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qgnomeplatform should be able to decide the style.

In theory, when Fedora implements https://pagure.io/fedora-workstation/issue/351,
users of `none` might follow the change and use Fusion as the style.
---
 nixos/modules/config/qt.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index 00ef26826f24..2f0245f0fa90 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.qt;
 
-  isQGnome = cfg.platformTheme == "gnome" && builtins.elem cfg.style ["adwaita" "adwaita-dark"];
+  isQGnome = cfg.platformTheme == "gnome" && builtins.elem cfg.style ["adwaita" "adwaita-dark" "none"];
   isQtStyle = cfg.platformTheme == "gtk2" && !(builtins.elem cfg.style ["adwaita" "adwaita-dark"]);
   isQt5ct = cfg.platformTheme == "qt5ct";
   isLxqt = cfg.platformTheme == "lxqt";
@@ -80,6 +80,7 @@ in
           "gtk2"
           "motif"
           "plastique"
+          "none"
         ];
         example = "adwaita";
         relatedPackages = [
@@ -96,6 +97,8 @@ in
             [adwaita](https://github.com/FedoraQt/adwaita-qt)
           - `cleanlooks`, `gtk2`, `motif`, `plastique`: Use styles from
             [qtstyleplugins](https://github.com/qt/qtstyleplugins)
+          - `none`: Don't set QT_STYLE_OVERRIDE, can be useful when
+            theme engine handles the style for you
         '';
       };
     };
@@ -105,7 +108,7 @@ in
 
     environment.variables = {
       QT_QPA_PLATFORMTHEME = cfg.platformTheme;
-      QT_STYLE_OVERRIDE = mkIf (! (isQt5ct || isLxqt || isKde)) cfg.style;
+      QT_STYLE_OVERRIDE = mkIf (!(isQt5ct || isLxqt || isKde) && (cfg.style != "none")) cfg.style;
     };
 
     environment.profileRelativeSessionVariables = let
