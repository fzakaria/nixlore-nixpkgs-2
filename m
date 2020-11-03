From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_?= =?utf-8?q?work_on_NixOS_20.09?=
Date: Tue, 03 Nov 2020 03:15:59 +0000
Message-ID: <98009.c720881738@nixpkgs.nixlore.dev>
In-Reply-To: <98009@nixpkgs.nixlore.dev>
References: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-720881738
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unclechu 
vlc is still built with 5.14
I suppose this should resolve issue for both Qt 5.14 and Qt 5.15 programs
```diff
diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 1a90c610a5b..0e3bc2ae5cd 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -66,6 +66,11 @@ let
         ./qtbase.patch.d/0009-qtbase-qtpluginpath.patch
         ./qtbase.patch.d/0010-qtbase-assert.patch
         ./qtbase.patch.d/0011-fix-header_module.patch
+        (fetchpatch {
+          url = "https://codereview.qt-project.org/gitweb?p=qt/qtbase.git;a=patch;h=7218665699e31ac8eebab17afd684d1a56d12ac3";
+          name = "Ensure-styles-always-get-to-polish-the-application-palette";
+          sha256 = "1nwpds9rd7sfx7mw79d2vk3xynnqijn36mgvi7c8kyss1hp7g6iz";
+        })
       ];
     qtdeclarative = [ ./qtdeclarative.patch ];
     qtscript = [ ./qtscript.patch ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b04ab9e25b..f02bb999ae2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18799,7 +18799,13 @@ in
 
   adementary-theme = callPackage ../data/themes/adementary { };
 
-  adwaita-qt = libsForQt5.callPackage ../data/themes/adwaita-qt { };
+  adwaita-qt = symlinkJoin {
+    name = "adwaita-qt";
+    paths = [
+      (libsForQt5.callPackage ../data/themes/adwaita-qt { })
+      (libsForQt514.callPackage ../data/themes/adwaita-qt { })
+    ];
+  };
 
   agave = callPackage ../data/fonts/agave { };
 

```
