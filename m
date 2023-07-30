From: "Jason Moggridge" <github_hou1@jmoggr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sabnzbd: add 'dataDir' option
Date: Sun, 30 Jul 2023 13:54:26 +0000
Message-ID: <246192.patch.585f57868d3e@nixpkgs.nixlore.dev>
In-Reply-To: <246192@nixpkgs.nixlore.dev>
References: <246192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246192/commits/585f57868d3ed237f0ae885106fce9dc974790ca
X-GitHub-Login: jmoggr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sabnzbd.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/sabnzbd.nix b/nixos/modules/services/networking/sabnzbd.nix
index 8f3545df8995..d947ba7d90cf 100644
--- a/nixos/modules/services/networking/sabnzbd.nix
+++ b/nixos/modules/services/networking/sabnzbd.nix
@@ -26,10 +26,17 @@ in
 
       configFile = mkOption {
         type = types.path;
-        default = "/var/lib/sabnzbd/sabnzbd.ini";
+        default = "${cfg.dataDir}/sabnzbd.ini";
+        defaultText = literalExpression ''"''${dataDir}/sabnzbd.ini"'';
         description = lib.mdDoc "Path to config file.";
       };
 
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/sabnzbd/";
+        description = lib.mdDoc "The directory where sabnzbd stores its data files.";
+      };
+
       user = mkOption {
         default = "sabnzbd";
         type = types.str;
@@ -53,7 +60,7 @@ in
           uid = config.ids.uids.sabnzbd;
           group = "sabnzbd";
           description = "sabnzbd user";
-          home = "/var/lib/sabnzbd/";
+          home = cfg.dataDir;
           createHome = true;
     };
 
