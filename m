From: "Michel Weitbrecht" <slothofanarchy1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/clamav-unofficial-sigs: Remove unnecessary options
Date: Wed, 09 Dec 2020 14:38:50 +0000
Message-ID: <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
In-Reply-To: <106453@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453/commits/b26cb68b478133ecf279eea4512e29dddc52e4e7
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/clamav-unofficial-sigs.nix       | 20 ++-----------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
index 89def1a536cc..ee1bf1c065db 100644
--- a/nixos/modules/services/security/clamav-unofficial-sigs.nix
+++ b/nixos/modules/services/security/clamav-unofficial-sigs.nix
@@ -6,18 +6,6 @@ in {
   options.services.clamav-unofficial-sigs = with types; {
     enable = mkEnableOption "Unofficial ClamAV signatures";
 
-    user = mkOption {
-      type = str;
-      description = "User to run systemd service under";
-      default = "clamav";
-    };
-
-    group = mkOption {
-      type = str;
-      description = "Group to run systemd service under. Should be the same as used by clamav in order to allow this service access to the clamav database.";
-      default = "clamav";
-    };
-
     extraConfig = mkOption {
       type = attrsOf str;
       description = "Extra key-value pairs to configure in user.conf";
@@ -33,18 +21,14 @@ in {
   };
 
   config = mkIf cfg.enable {
-    systemd.tmpfiles.rules = [
-      "d /var/lib/secrets/clamav-unofficial-sigs 0700 ${cfg.user} ${cfg.group} -"
-    ];
-
     systemd.services.clamav-unofficial-sigs = {
       startAt = "hourly";
       description = "Update unofficial ClamAV signatures";
 
       serviceConfig = {
         ExecStart = "${pkgs.clamav-unofficial-sigs}/bin/clamav-unofficial-sigs";
-        User = "${cfg.user}";
-        Group = "${cfg.group}";
+        User = "clamav";
+        Group = "clamav";
         StateDirectory = "clamav-unofficial-sigs";
         ReadWritePaths = [ "/var/lib/clamav/" ];
 
