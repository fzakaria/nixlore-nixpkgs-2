From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Small fixes
Date: Fri, 10 Dec 2021 20:59:23 +0000
Message-ID: <150130.patch.9230b88a736e@nixpkgs.nixlore.dev>
In-Reply-To: <150130@nixpkgs.nixlore.dev>
References: <150130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150130/commits/9230b88a736e120922b22c4e7833dd908e119d6c
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/guix.nix | 27 ++++++++++++---------
 pkgs/development/guix/guix.nix              | 18 +++++++-------
 2 files changed, 24 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
index 947dc7393938..e9aa738dbc92 100644
--- a/nixos/modules/services/development/guix.nix
+++ b/nixos/modules/services/development/guix.nix
@@ -1,7 +1,5 @@
 { config, pkgs, lib, ... }:
 
-with lib;
-
 let
 
   cfg = config.services.guix;
@@ -20,30 +18,30 @@ let
 
 in
 {
-
   options.services.guix = {
-    enable = mkEnableOption "GNU Guix package manager";
-    package = mkOption {
-      type = types.package;
+    enable = lib.mkEnableOption "GNU Guix package manager";
+    package = lib.mkOption {
+      type = lib.types.package;
       default = pkgs.guix;
       defaultText = "pkgs.guix";
       description = "Package that contains the guix binary and initial store.";
     };
   };
 
-  config = mkIf (cfg.enable) {
+  config = lib.mkIf (cfg.enable) {
 
     users = {
       extraUsers = lib.fold (a: b: a // b) { } (builtins.map buildGuixUser (lib.range 1 10));
       extraGroups.guixbuild = { name = "guixbuild"; };
     };
 
+    # /root/.config/guix/current/lib/systemd/system/guix-daemon.service
     systemd.services.guix-daemon = {
       enable = true;
       description = "Build daemon for GNU Guix";
       serviceConfig = {
         ExecStart = "/var/guix/profiles/per-user/root/current-guix/bin/guix-daemon --build-users-group=guixbuild";
-        Environment = "GUIX_LOCPATH=/var/guix/profiles/per-user/root/guix-profile/lib/locale";
+        Environment = [ "GUIX_LOCPATH=/var/guix/profiles/per-user/root/guix-profile/lib/locale" "LC_ALL=en_US.utf8" ];
         RemainAfterExit = "yes";
 
         # See <https://lists.gnu.org/archive/html/guix-devel/2016-04/msg00608.html>.
@@ -55,7 +53,6 @@ in
     };
 
     system.activationScripts.guix = ''
-
       # copy initial /gnu/store
       if [ ! -d /gnu/store ]
       then
@@ -79,10 +76,14 @@ in
       fi
 
       # authorize substitutes
-      GUIX_PROFILE="`echo ~root`/.config/guix/current"; source $GUIX_PROFILE/etc/profile
-      guix archive --authorize < ~root/.config/guix/current/share/guix/ci.guix.info.pub
+      GUIX_PROFILE="`echo ~root`/.config/guix/current"; \
+      source $GUIX_PROFILE/etc/profile
+      guix archive --authorize < ~root/.config/guix/current/share/guix/ci.guix.gnu.org.pub
+      # probably enable after next stable release
+      # guix archive --authorize < ~root/.config/guix/current/share/guix/bordeaux.guix.gnu.org.pub
     '';
 
+    # you need to relogin for these to execute
     environment.shellInit = ''
       # Make the Guix command available to users
       export PATH="/var/guix/profiles/per-user/root/current-guix/bin:$PATH"
@@ -90,7 +91,9 @@ in
       export GUIX_LOCPATH="$HOME/.guix-profile/lib/locale"
       export PATH="$HOME/.guix-profile/bin:$PATH"
       export INFOPATH="$HOME/.guix-profile/share/info:$INFOPATH"
+
+      export GUIX_PROFILE="$HOME/.config/guix/current"
+      test -f $GUIX_PROFILE/etc/profile && . "$GUIX_PROFILE/etc/profile"
     '';
   };
-
 }
diff --git a/pkgs/development/guix/guix.nix b/pkgs/development/guix/guix.nix
index 8eff1f9a6c1b..b0a4d3ce1183 100644
--- a/pkgs/development/guix/guix.nix
+++ b/pkgs/development/guix/guix.nix
@@ -1,15 +1,16 @@
-{ stdenv, fetchurl }:
+{ stdenv, lib, fetchurl }:
+
 stdenv.mkDerivation rec
 {
   name = "guix-${version}";
-  version = "1.0.0";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "https://ftp.gnu.org/gnu/guix/guix-binary-${version}.${stdenv.targetPlatform.system}.tar.xz";
     sha256 = {
-      "x86_64-linux" = "11y9nnicd3ah8dhi51mfrjmi8ahxgvx1mhpjvsvdzaz07iq56333";
-      "i686-linux" = "14qkz12nsw0cm673jqx0q6ls4m2bsig022iqr0rblpfrgzx20f0i";
-      "aarch64-linux" = "0qzlpvdkiwz4w08xvwlqdhz35mjfmf1v3q8mv7fy09bk0y3cwzqs";
+      "x86_64-linux" = "sha256-xffvtIlHVF5J0tr0jQ+DLzXSqNGfZdqvYHlCWsMnwFA=";
+      "i686-linux" = "sha256-QHOK7hFh8LmRFK+EnNBNqfDNwQ0ia0lqRiHov9uyG2Q=";
+      "aarch64-linux" = "sha256-RE9lNs9ZWWNhI6xxjbm4UHFQLkhVVbLYAb8pNpMIEM4=";
     }."${stdenv.targetPlatform.system}";
   };
   sourceRoot = ".";
@@ -32,12 +33,11 @@ stdenv.mkDerivation rec
     ln -s /var/guix/profiles/per-user/root/current-guix/bin/guix-daemon $out/bin/guix-daemon
   '';
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "The GNU Guix package manager";
     homepage = https://www.gnu.org/software/guix/;
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.johnazoidberg ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ johnazoidberg mohe2015 ];
     platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" ];
   };
-
 }
