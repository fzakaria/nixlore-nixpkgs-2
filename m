From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: add services.auto-cpufreq.package option
Date: Fri, 30 Jun 2023 12:45:29 +0000
Message-ID: <240722.patch.f171e561b9b2@nixpkgs.nixlore.dev>
In-Reply-To: <240722@nixpkgs.nixlore.dev>
References: <240722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240722/commits/f171e561b9b2e038ad47b0c8a4dc39c7e5a7634a
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/auto-cpufreq.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/auto-cpufreq.nix b/nixos/modules/services/hardware/auto-cpufreq.nix
index fd2e03ef12f5..c13bc35400ec 100644
--- a/nixos/modules/services/hardware/auto-cpufreq.nix
+++ b/nixos/modules/services/hardware/auto-cpufreq.nix
@@ -11,6 +11,15 @@ in {
     services.auto-cpufreq = {
       enable = mkEnableOption (lib.mdDoc "auto-cpufreq daemon");
 
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.auto-cpufreq;
+        defaultText = lib.literalExpression "pkgs.auto-cpufreq";
+        description = lib.mdDoc ''
+          The package to use for auto-cpufreq
+        '';
+      };
+
       settings = mkOption {
         description = lib.mdDoc ''
           Configuration for `auto-cpufreq`.
@@ -26,10 +35,10 @@ in {
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.auto-cpufreq ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd = {
-      packages = [ pkgs.auto-cpufreq ];
+      packages = [ cfg.package ];
       services.auto-cpufreq = {
         # Workaround for https://github.com/NixOS/nixpkgs/issues/81138
         wantedBy = [ "multi-user.target" ];
@@ -37,7 +46,7 @@ in {
 
         serviceConfig.ExecStart = [
           ""
-          "${lib.getExe pkgs.auto-cpufreq} --daemon --config ${cfgFile}"
+          "${lib.getExe cfg.package} --daemon --config ${cfgFile}"
         ];
       };
     };
