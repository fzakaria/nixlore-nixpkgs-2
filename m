From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] guix: reformat
Date: Fri, 10 Dec 2021 20:59:22 +0000
Message-ID: <150130.patch.442c774cb5cd@nixpkgs.nixlore.dev>
In-Reply-To: <150130@nixpkgs.nixlore.dev>
References: <150130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150130/commits/442c774cb5cd8065a96ce10d494f4c89de023f9d
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/guix.nix | 19 +++---
 pkgs/development/guix/guix.nix              | 69 +++++++++++----------
 2 files changed, 45 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
index 8ca07d755f06..947dc7393938 100644
--- a/nixos/modules/services/development/guix.nix
+++ b/nixos/modules/services/development/guix.nix
@@ -1,4 +1,4 @@
-{config, pkgs, lib, ...}:
+{ config, pkgs, lib, ... }:
 
 with lib;
 
@@ -10,7 +10,7 @@ let
     {
       "guixbuilder${builtins.toString i}" = {
         group = "guixbuild";
-        extraGroups = ["guixbuild"];
+        extraGroups = [ "guixbuild" ];
         home = "/var/empty";
         shell = pkgs.nologin;
         description = "Guix build user ${builtins.toString i}";
@@ -18,7 +18,8 @@ let
       };
     };
 
-in {
+in
+{
 
   options.services.guix = {
     enable = mkEnableOption "GNU Guix package manager";
@@ -33,22 +34,22 @@ in {
   config = mkIf (cfg.enable) {
 
     users = {
-      extraUsers = lib.fold (a: b: a // b) {} (builtins.map buildGuixUser (lib.range 1 10));
-      extraGroups.guixbuild = {name = "guixbuild";};
+      extraUsers = lib.fold (a: b: a // b) { } (builtins.map buildGuixUser (lib.range 1 10));
+      extraGroups.guixbuild = { name = "guixbuild"; };
     };
 
     systemd.services.guix-daemon = {
       enable = true;
       description = "Build daemon for GNU Guix";
       serviceConfig = {
-        ExecStart="/var/guix/profiles/per-user/root/current-guix/bin/guix-daemon --build-users-group=guixbuild";
-        Environment="GUIX_LOCPATH=/var/guix/profiles/per-user/root/guix-profile/lib/locale";
-        RemainAfterExit="yes";
+        ExecStart = "/var/guix/profiles/per-user/root/current-guix/bin/guix-daemon --build-users-group=guixbuild";
+        Environment = "GUIX_LOCPATH=/var/guix/profiles/per-user/root/guix-profile/lib/locale";
+        RemainAfterExit = "yes";
 
         # See <https://lists.gnu.org/archive/html/guix-devel/2016-04/msg00608.html>.
         # Some package builds (for example, go@1.8.1) may require even more than
         # 1024 tasks.
-        TasksMax="8192";
+        TasksMax = "8192";
       };
       wantedBy = [ "multi-user.target" ];
     };
diff --git a/pkgs/development/guix/guix.nix b/pkgs/development/guix/guix.nix
index 28e2c127e9da..8eff1f9a6c1b 100644
--- a/pkgs/development/guix/guix.nix
+++ b/pkgs/development/guix/guix.nix
@@ -1,42 +1,43 @@
-{stdenv, fetchurl}:
+{ stdenv, fetchurl }:
 stdenv.mkDerivation rec
-  { name = "guix-${version}";
-    version = "1.0.0";
+{
+  name = "guix-${version}";
+  version = "1.0.0";
 
-    src = fetchurl {
-      url = "https://ftp.gnu.org/gnu/guix/guix-binary-${version}.${stdenv.targetPlatform.system}.tar.xz";
-      sha256 = {
-        "x86_64-linux" = "11y9nnicd3ah8dhi51mfrjmi8ahxgvx1mhpjvsvdzaz07iq56333";
-        "i686-linux" = "14qkz12nsw0cm673jqx0q6ls4m2bsig022iqr0rblpfrgzx20f0i";
-        "aarch64-linux" = "0qzlpvdkiwz4w08xvwlqdhz35mjfmf1v3q8mv7fy09bk0y3cwzqs";
-        }."${stdenv.targetPlatform.system}";
-    };
-    sourceRoot = ".";
+  src = fetchurl {
+    url = "https://ftp.gnu.org/gnu/guix/guix-binary-${version}.${stdenv.targetPlatform.system}.tar.xz";
+    sha256 = {
+      "x86_64-linux" = "11y9nnicd3ah8dhi51mfrjmi8ahxgvx1mhpjvsvdzaz07iq56333";
+      "i686-linux" = "14qkz12nsw0cm673jqx0q6ls4m2bsig022iqr0rblpfrgzx20f0i";
+      "aarch64-linux" = "0qzlpvdkiwz4w08xvwlqdhz35mjfmf1v3q8mv7fy09bk0y3cwzqs";
+    }."${stdenv.targetPlatform.system}";
+  };
+  sourceRoot = ".";
 
-    outputs = [ "out" "store" "var" ];
-    phases = [ "unpackPhase" "installPhase" ];
+  outputs = [ "out" "store" "var" ];
+  phases = [ "unpackPhase" "installPhase" ];
 
-    installPhase = ''
-      # copy the /gnu/store content
-      mkdir -p $store
-      cp -r gnu $store
+  installPhase = ''
+    # copy the /gnu/store content
+    mkdir -p $store
+    cp -r gnu $store
 
-      # copy /var content
-      mkdir -p $var
-      cp -r var $var
+    # copy /var content
+    mkdir -p $var
+    cp -r var $var
 
-      # link guix binaries
-      mkdir -p $out/bin
-      ln -s /var/guix/profiles/per-user/root/current-guix/bin/guix $out/bin/guix
-      ln -s /var/guix/profiles/per-user/root/current-guix/bin/guix-daemon $out/bin/guix-daemon
-    '';
+    # link guix binaries
+    mkdir -p $out/bin
+    ln -s /var/guix/profiles/per-user/root/current-guix/bin/guix $out/bin/guix
+    ln -s /var/guix/profiles/per-user/root/current-guix/bin/guix-daemon $out/bin/guix-daemon
+  '';
 
-    meta = with stdenv.lib; {
-      description = "The GNU Guix package manager";
-      homepage = https://www.gnu.org/software/guix/;
-      license = licenses.gpl3Plus;
-      maintainers = [ maintainers.johnazoidberg ];
-      platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" ];
-    };
+  meta = with stdenv.lib; {
+    description = "The GNU Guix package manager";
+    homepage = https://www.gnu.org/software/guix/;
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.johnazoidberg ];
+    platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" ];
+  };
 
-  }
+}
