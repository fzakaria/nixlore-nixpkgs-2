From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] rose-pine-gtk: squash variants into one package
Date: Tue, 03 Jan 2023 17:54:15 +0000
Message-ID: <208903.patch.ab43cc69fa56@nixpkgs.nixlore.dev>
In-Reply-To: <208903@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903/commits/ab43cc69fa5621c7f728ee0a58ce88d226ac61f4
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/rose-pine/default.nix      | 20 +++++------------
 pkgs/data/themes/rose-pine-gtk/default.nix | 26 +++++-----------------
 pkgs/top-level/all-packages.nix            |  4 ----
 3 files changed, 11 insertions(+), 39 deletions(-)

diff --git a/pkgs/data/icons/rose-pine/default.nix b/pkgs/data/icons/rose-pine/default.nix
index 73571a538dc3..a19b786f4ee8 100644
--- a/pkgs/data/icons/rose-pine/default.nix
+++ b/pkgs/data/icons/rose-pine/default.nix
@@ -2,21 +2,9 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  variant ? "default",
-}: let
-  source-locations = {
-    default = "icons/rose-pine-icons";
-    moon = "icons/rose-pine-moon-icons";
-    dawn = "icons/rose-pine-dawn-icons";
-  };
-
-  source-location =
-    if builtins.hasAttr variant source-locations
-    then source-locations.${variant}
-    else abort "unknown rose-pine variant ${variant}";
-in
+}:
   stdenv.mkDerivation rec {
-    pname = "rose-pine-${variant}-icon-theme";
+    pname = "rose-pine-icon-theme";
     version = "unstable-2022-09-01";
 
     src = fetchFromGitHub {
@@ -33,7 +21,9 @@ in
       runHook preInstall
 
       mkdir -p $out/share/icons
-      mv ${source-location} $out/share/icons/rose-pine
+      mv icons/rose-pine-icons $out/share/icons/rose-pine
+      mv icons/rose-pine-dawn-icons $out/share/icons/rose-pine-dawn
+      mv icons/rose-pine-moon-icons $out/share/icons/rose-pine-moon
 
       runHook postInstall
     '';
diff --git a/pkgs/data/themes/rose-pine-gtk/default.nix b/pkgs/data/themes/rose-pine-gtk/default.nix
index 25ba5f121a89..309b115d6bef 100644
--- a/pkgs/data/themes/rose-pine-gtk/default.nix
+++ b/pkgs/data/themes/rose-pine-gtk/default.nix
@@ -4,20 +4,8 @@
   lib,
   gnome-themes-extra,
   gtk-engine-murrine,
-  gtk_engines,
-  variant ? "default",
-}: let
-  source-locations = {
-    default = "gtk3/rose-pine-gtk";
-    moon = "gtk3/rose-pine-moon-gtk";
-    dawn = "gtk3/rose-pine-dawn-gtk";
-  };
-
-  source-location =
-    if builtins.hasAttr variant source-locations
-    then source-locations.${variant}
-    else abort "unknown rose-pine variant ${variant}";
-in
+  gtk_engines
+}:
   stdenv.mkDerivation rec {
     pname = "rose-pine-${variant}-gtk-theme";
     version = "unstable-2022-09-01";
@@ -45,12 +33,10 @@ in
       runHook preInstall
 
       mkdir -p $out/share/themes
-      mv ${source-location} $out/share/themes/rose-pine
-      ${
-        if variant == "moon"
-        then "mv gnome_shell/moon/gnome-shell $out/share/themes/rose-pine"
-        else ""
-      }
+      mv gtk3/rose-pine-gtk $out/share/themes/rose-pine
+      mv gtk3/rose-pine-moon-gtk $out/share/themes/rose-pine-moon
+      mv gtk3/rose-pine-dawn-gtk $out/share/themes/rose-pine-dawn
+      mv gnome_shell/moon/gnome-shell $out/share/themes/rose-pine-moon
 
       runHook postInstall
     '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e3392ff47f1..a0dba17464ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27195,11 +27195,7 @@ with pkgs;
   roapi-http = callPackage ../servers/roapi/http.nix { };
 
   rose-pine-gtk-theme = callPackage ../data/themes/rose-pine-gtk { };
-  rose-pine-dawn-gtk-theme = callPackage ../data/themes/rose-pine-gtk { variant = "dawn"; };
-  rose-pine-moon-gtk-theme = callPackage ../data/themes/rose-pine-gtk { variant = "moon"; };
   rose-pine-icon-theme = callPackage ../data/icons/rose-pine { };
-  rose-pine-dawn-icon-theme = callPackage ../data/icons/rose-pine { variant = "dawn"; };
-  rose-pine-moon-icon-theme = callPackage ../data/icons/rose-pine { variant = "moon"; };
 
   route159 = callPackage ../data/fonts/route159 { };
 
