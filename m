From: "Yuu Yin" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] modelio: use swt insteead of swt-jdk8
Date: Sun, 09 Jan 2022 21:23:19 +0000
Message-ID: <154188.patch.4d090b1b063c@nixpkgs.nixlore.dev>
In-Reply-To: <154188@nixpkgs.nixlore.dev>
References: <154188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154188/commits/4d090b1b063c65db5c87ca1bab702b2ca3401c5e
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/engineering/modelio/default.nix   | 24 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/science/engineering/modelio/default.nix b/pkgs/applications/science/engineering/modelio/default.nix
index da4fd4b78c7d..35ccb7e99934 100644
--- a/pkgs/applications/science/engineering/modelio/default.nix
+++ b/pkgs/applications/science/engineering/modelio/default.nix
@@ -20,8 +20,10 @@
 , jre8
 , libXtst
 , perl
-, python
-, swt_jdk8
+, python2
+, swt
+# , swt_jdk8
+# , swt-jdk8-gtk3
 , webkitgtk
 }:
 
@@ -41,9 +43,9 @@ let
   });
   maven = maven360;
 
-  swt-jdk8-gtk3 = swt_jdk8.overrideAttrs (oldAttrs: {
-    gtk = gtk;
-  });
+  # swt-jdk8-gtk3 = swt_jdk8.overrideAttrs (oldAttrs: {
+  #   gtk = gtk;
+  # });
 in (javaPackages.mavenfod.override {
   inherit maven;
 }) rec {
@@ -92,14 +94,15 @@ in (javaPackages.mavenfod.override {
     glib # libglib2
     glibc # libc6
     # gtk2 # libgtk2
-    gtk # libgtk2
+    gtk
     # java.lang.NoClassDefFoundError: javax/xml/bind/JAXBException javax/xml/bind/JAXBException
     openjdk8 # java 8
     libXtst # libxtst6
     perl # plugins/.*.pl
-    python # modelio/{app,platform}/.*.py
+    python2 # modelio/{app,platform}/.*.py
     # javascript # {{modelio/{app,platform}},{doc/plugins}}/.*.js
-    swt-jdk8-gtk3 #
+    # swt-jdk8-gtk3 #
+    swt
     webkitgtk # libwebkitgtk-1.0
   ];
 
@@ -123,8 +126,9 @@ in (javaPackages.mavenfod.override {
 
     makeWrapper $out/modelio $out/bin/modelio \
       --prefix PATH : ${openjdk8}/bin \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ gcc glib gtk swt-jdk8-gtk3 webkitgtk ])} \
-      --prefix SWT_GTK3 : 1 \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ gcc glib gtk swt webkitgtk ])} \
+      --prefix SWT_GTK2 : 1 \
+      --prefix SWT_GTK3 : 0 \
       --prefix SWT_WEBKIT2 : 1 \
       --prefix LIBOVERLAY_SCROLLBAR : 0 \
       --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea0289ca7a4b..4de4f20d7df0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35857,7 +35857,9 @@ with pkgs;
 
   modelio = callPackage ../applications/science/engineering/modelio {
     inherit (eclipses) eclipse-sdk;
-    gtk = lib.getDev gtk3;
+    # gtk = lib.getDev gtk2;
+    gtk = gtk2;
+    swt = swt_jdk8;
   };
   
   moda = callPackage ../applications/science/engineering/moda {
