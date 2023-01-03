From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] rose-pine-gtk: format
Date: Tue, 03 Jan 2023 17:54:14 +0000
Message-ID: <208903.patch.99a82dd36063@nixpkgs.nixlore.dev>
In-Reply-To: <208903@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903/commits/99a82dd360635933294b9b1b09106983b3d284f9
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/rose-pine-gtk/default.nix | 89 +++++++++++-----------
 1 file changed, 45 insertions(+), 44 deletions(-)

diff --git a/pkgs/data/themes/rose-pine-gtk/default.nix b/pkgs/data/themes/rose-pine-gtk/default.nix
index f40916ff063e..25ba5f121a89 100644
--- a/pkgs/data/themes/rose-pine-gtk/default.nix
+++ b/pkgs/data/themes/rose-pine-gtk/default.nix
@@ -1,10 +1,11 @@
-{ stdenv
-, fetchFromGitHub
-, lib
-, gnome-themes-extra
-, gtk-engine-murrine
-, gtk_engines
-, variant ? "default"
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  gnome-themes-extra,
+  gtk-engine-murrine,
+  gtk_engines,
+  variant ? "default",
 }: let
   source-locations = {
     default = "gtk3/rose-pine-gtk";
@@ -17,48 +18,48 @@
     then source-locations.${variant}
     else abort "unknown rose-pine variant ${variant}";
 in
-stdenv.mkDerivation rec {
-  pname = "rose-pine-${variant}-gtk-theme";
-  version = "unstable-2022-09-01";
+  stdenv.mkDerivation rec {
+    pname = "rose-pine-${variant}-gtk-theme";
+    version = "unstable-2022-09-01";
 
-  src = fetchFromGitHub {
-    owner = "rose-pine";
-    repo = "gtk";
-    rev = "7a4c40989fd42fd8d4a797f460c79fc4a085c304";
-    sha256 = "0q74wjyrsjyym770i3sqs071bvanwmm727xzv50wk6kzvpyqgi67";
-  };
+    src = fetchFromGitHub {
+      owner = "rose-pine";
+      repo = "gtk";
+      rev = "7a4c40989fd42fd8d4a797f460c79fc4a085c304";
+      sha256 = "0q74wjyrsjyym770i3sqs071bvanwmm727xzv50wk6kzvpyqgi67";
+    };
 
-  buildInputs = [
-    gnome-themes-extra # adwaita engine for Gtk2
-    gtk_engines # pixmap engine for Gtk2
-  ];
+    buildInputs = [
+      gnome-themes-extra # adwaita engine for Gtk2
+      gtk_engines # pixmap engine for Gtk2
+    ];
 
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine # murrine engine for Gtk2
-  ];
+    propagatedUserEnvPkgs = [
+      gtk-engine-murrine # murrine engine for Gtk2
+    ];
 
-  # avoid the makefile which is only for theme maintainers
-  dontBuild = true;
+    # avoid the makefile which is only for theme maintainers
+    dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    mkdir -p $out/share/themes
-    mv ${source-location} $out/share/themes/rose-pine
-    ${
-    if variant == "moon"
-    then "mv gnome_shell/moon/gnome-shell $out/share/themes/rose-pine"
-    else ""
-    }
+      mkdir -p $out/share/themes
+      mv ${source-location} $out/share/themes/rose-pine
+      ${
+        if variant == "moon"
+        then "mv gnome_shell/moon/gnome-shell $out/share/themes/rose-pine"
+        else ""
+      }
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
-  meta = with lib; {
-    description = "Rosé Pine theme for GTK";
-    homepage = "https://github.com/rose-pine/gtk";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo the-argus ];
-  };
-}
+    meta = with lib; {
+      description = "Rosé Pine theme for GTK";
+      homepage = "https://github.com/rose-pine/gtk";
+      license = licenses.gpl3Only;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [romildo the-argus];
+    };
+  }
