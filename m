From: "Jakob Leifhelm" <jakob.leifhelm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/picom: Add package option
Date: Sat, 13 Feb 2021 15:40:51 +0000
Message-ID: <113011.patch.ecaa3c5c526e@nixpkgs.nixlore.dev>
In-Reply-To: <113011@nixpkgs.nixlore.dev>
References: <113011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113011/commits/ecaa3c5c526e26b41f5a9b6f0de7c7610656abb8
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/picom.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 977d0fea2192..e9439e8ab267 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -61,6 +61,14 @@ in {
       '';
     };
 
+    package = mkOption {
+      type = types.package;
+      default = pkgs.picom;
+      description = ''
+        The Picom derivation to use.
+      '';
+    };
+
     experimentalBackends = mkOption {
       type = types.bool;
       default = false;
@@ -310,14 +318,14 @@ in {
       };
 
       serviceConfig = {
-        ExecStart = "${pkgs.picom}/bin/picom --config ${configFile}"
+        ExecStart = "${cfg.package}/bin/picom --config ${configFile}"
           + (optionalString cfg.experimentalBackends " --experimental-backends");
         RestartSec = 3;
         Restart = "always";
       };
     };
 
-    environment.systemPackages = [ pkgs.picom ];
+    environment.systemPackages = [ cfg.package ];
   };
 
   meta.maintainers = with lib.maintainers; [ rnhmjoj ];
