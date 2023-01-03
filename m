From: "Ian McFarlane" <70479099+the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] rose-pine-gtk: use nixpkgs-fmt, NoCC, and update icon cache
Date: Tue, 03 Jan 2023 17:54:18 +0000
Message-ID: <208903.patch.fc0c3f538258@nixpkgs.nixlore.dev>
In-Reply-To: <208903@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903/commits/fc0c3f538258b2973f46b50098a99bcc14779843
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/rose-pine/default.nix      | 19 ++++++++++++++-----
 pkgs/data/themes/rose-pine-gtk/default.nix | 16 ++++++++--------
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/data/icons/rose-pine/default.nix b/pkgs/data/icons/rose-pine/default.nix
index 6ce6f1d59a33..051294c5d3a8 100644
--- a/pkgs/data/icons/rose-pine/default.nix
+++ b/pkgs/data/icons/rose-pine/default.nix
@@ -1,9 +1,10 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, gtk3
 }:
-stdenv.mkDerivation rec {
+
+stdenvNoCC.mkDerivation rec {
   pname = "rose-pine-icon-theme";
   version = "unstable-2022-09-01";
 
@@ -14,6 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "0q74wjyrsjyym770i3sqs071bvanwmm727xzv50wk6kzvpyqgi67";
   };
 
+  nativeBuildInputs = [
+    gtk3
+  ];
+
   # avoid the makefile which is only for the theme maintainers
   dontBuild = true;
 
@@ -25,6 +30,10 @@ stdenv.mkDerivation rec {
     mv icons/rose-pine-dawn-icons $out/share/icons/rose-pine-dawn
     mv icons/rose-pine-moon-icons $out/share/icons/rose-pine-moon
 
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache $theme
+    done
+
     runHook postInstall
   '';
 
diff --git a/pkgs/data/themes/rose-pine-gtk/default.nix b/pkgs/data/themes/rose-pine-gtk/default.nix
index 707b05fd8e2a..4211864139df 100644
--- a/pkgs/data/themes/rose-pine-gtk/default.nix
+++ b/pkgs/data/themes/rose-pine-gtk/default.nix
@@ -1,12 +1,12 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  gtk_engines,
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, gnome-themes-extra
+, gtk-engine-murrine
+, gtk_engines
 }:
-stdenv.mkDerivation rec {
+
+stdenvNoCC.mkDerivation rec {
   pname = "rose-pine-gtk-theme";
   version = "unstable-2022-09-01";
 
