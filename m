From: "Dmitriy" <43755002+psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i2pd: Fix dataDir, Add log output option
Date: Mon, 22 Nov 2021 23:33:41 +0000
Message-ID: <147063.patch.a9aa080c580c@nixpkgs.nixlore.dev>
In-Reply-To: <147063@nixpkgs.nixlore.dev>
References: <147063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147063/commits/a9aa080c580cfffbe535bd0b585b1ddfde29b829
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 25 +++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 34fda57b23d2..779ced687394 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -98,6 +98,7 @@ let
   i2pdConf = let
     opts = [
       notice
+      (strOpt "log" cfg.log)
       (strOpt "loglevel" cfg.logLevel)
       (boolOpt "logclftime" cfg.logCLFTime)
       (boolOpt "ipv4" cfg.enableIPv4)
@@ -105,10 +106,10 @@ let
       (boolOpt "notransit" cfg.notransit)
       (boolOpt "floodfill" cfg.floodfill)
       (intOpt "netid" cfg.netid)
-    ] ++ (optionalNullInt "bandwidth" cfg.bandwidth)
+    ] ++ (optionalNullString "logfile" cfg.logFile)
+      ++ (optionalNullInt "bandwidth" cfg.bandwidth)
       ++ (optionalNullInt "port" cfg.port)
       ++ (optionalNullString "family" cfg.family)
-      ++ (optionalNullString "datadir" cfg.dataDir)
       ++ (optionalNullInt "share" cfg.share)
       ++ (optionalNullBool "ssu" cfg.ssu)
       ++ (optionalNullBool "ntcp" cfg.ntcp)
@@ -223,7 +224,8 @@ let
     in pkgs.writeText "i2pd-tunnels.conf" opts;
 
   i2pdFlags = concatStringsSep " " (
-    optional (cfg.address != null) ("--host=" + cfg.address) ++ [
+    optional (cfg.address != null) ("--host=" + cfg.address) ++
+    optional (cfg.dataDir != null) ("--datadir=" + cfg.dataDir) ++ [
     "--service"
     ("--conf=" + i2pdConf)
     ("--tunconf=" + tunnelConf)
@@ -260,6 +262,23 @@ in
         '';
       };
 
+      log = mkOption {
+        type = types.enum ["stdout" "file" "syslog"];
+        default = "stdout";
+        description = ''
+          Logs destination: stdout, file, syslog (stdout if not set or invalid)
+          (if daemon, stdout/unspecified are replaced by file in some cases)
+        '';
+      };
+
+      logFile = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        description = ''
+          Path to logfile (default - autodetect)
+        '';
+      };
+
       logLevel = mkOption {
         type = types.enum ["debug" "info" "warn" "error"];
         default = "error";
