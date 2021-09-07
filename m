From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/sane: avoid `sessionVariables` usage
Date: Tue, 07 Sep 2021 20:55:47 +0000
Message-ID: <137028.patch.6bbbf640bc31@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028/commits/6bbbf640bc3106c1eb347d509726e5d1c02ae6c7
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoiding usage of `environment.sessionVariables` allows the user (me!)
to change the SANE configuration on the fly without having to log out of
the system for the new environment variable containing the configuration
store path to be applied.
---
 nixos/modules/services/hardware/sane.nix | 53 +++++++++++++++++-------
 1 file changed, 38 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index caf232e234eb..0fba22bda057 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -3,12 +3,6 @@
 with lib;
 
 let
-
-  pkg = pkgs.sane-backends.override {
-    scanSnapDriversUnfree = config.hardware.sane.drivers.scanSnap.enable;
-    scanSnapDriversPackage = config.hardware.sane.drivers.scanSnap.package;
-  };
-
   sanedConf = pkgs.writeTextFile {
     name = "saned.conf";
     destination = "/etc/sane.d/saned.conf";
@@ -27,18 +21,49 @@ let
     '';
   };
 
+  saneConfig = pkgs.mkSaneConfig {
+    paths = baseDerivs ++ (singleton overridenPkg);
+    inherit (config.hardware.sane) disabledDefaultBackends;
+  };
+
   env = {
     SANE_CONFIG_DIR = config.hardware.sane.configDir;
-    LD_LIBRARY_PATH = [ "${saneConfig}/lib/sane" ];
+    LD_LIBRARY_PATH = "${saneConfig}/lib/sane";
+  };
+
+  overridenPkg = pkgs.sane-backends.override {
+    scanSnapDriversUnfree = config.hardware.sane.drivers.scanSnap.enable;
+    scanSnapDriversPackage = config.hardware.sane.drivers.scanSnap.package;
   };
 
-  backends = [ pkg netConf ] ++ optional config.services.saned.enable sanedConf ++ config.hardware.sane.extraBackends;
-  saneConfig = pkgs.mkSaneConfig { paths = backends; inherit (config.hardware.sane) disabledDefaultBackends; };
+
+  wrappedPkg = pkgs.runCommand "sane-backends-wrapper"
+    {
+      buildInputs = with pkgs; [ makeWrapper coreutils ];
+    }
+    (
+      let op = overridenPkg;
+      in
+      ''
+        for bin in ${op}/bin/*; do
+            fn="$(basename "$bin")"
+            makeWrapper $bin $out/bin/"$fn" \
+            ${
+              concatStringsSep " \\\n "
+              (mapAttrsToList (name: value: ''--set ${name} "${value}"'') env)
+            }
+        done
+      ''
+    );
+
+  baseDerivs = [ netConf ]
+    ++ optional config.services.saned.enable sanedConf
+    ++ config.hardware.sane.extraBackends;
+  derivsToInstall = baseDerivs ++ (singleton wrappedPkg);
 
   enabled = config.hardware.sane.enable || config.services.saned.enable;
 
 in
-
 {
 
   ###### interface
@@ -147,16 +172,14 @@ in
 
   };
 
-
   ###### implementation
 
   config = mkMerge [
     (mkIf enabled {
       hardware.sane.configDir = mkDefault "${saneConfig}/etc/sane.d";
 
-      environment.systemPackages = backends;
-      environment.sessionVariables = env;
-      services.udev.packages = backends;
+      environment.systemPackages = derivsToInstall;
+      services.udev.packages = derivsToInstall;
 
       users.groups.scanner.gid = config.ids.gids.scanner;
     })
@@ -166,7 +189,7 @@ in
 
       systemd.services."saned@" = {
         description = "Scanner Service";
-        environment = mapAttrs (name: val: toString val) env;
+        environment = env;
         serviceConfig = {
           User = "scanner";
           Group = "scanner";
