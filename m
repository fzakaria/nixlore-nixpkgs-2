From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/physlock: Add new options
Date: Fri, 29 Apr 2022 22:31:56 +0000
Message-ID: <170948.patch.a369d0f23e82@nixpkgs.nixlore.dev>
In-Reply-To: <170948@nixpkgs.nixlore.dev>
References: <170948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170948/commits/a369d0f23e8276e85d5416498470a2b90764b870
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/physlock.nix | 22 +++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/physlock.nix b/nixos/modules/services/security/physlock.nix
index cd7747659152..cb0892e32496 100644
--- a/nixos/modules/services/security/physlock.nix
+++ b/nixos/modules/services/security/physlock.nix
@@ -49,6 +49,22 @@ in
         '';
       };
 
+      displayIssue = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to display /etc/issue when locked with physlock.
+        '';
+      };
+
+      displayUser = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to display the currently logged in user when locked with physlock.
+        '';
+      };
+
       lockMessage = mkOption {
         type = types.str;
         default = "";
@@ -124,7 +140,11 @@ in
                 ++ cfg.lockOn.extraTargets;
         serviceConfig = {
           Type = "forking";
-          ExecStart = "${pkgs.physlock}/bin/physlock -d${optionalString cfg.muteKernelMessages "m"}${optionalString cfg.disableSysRq "s"}${optionalString (cfg.lockMessage != "") " -p \"${cfg.lockMessage}\""}";
+          ExecStart = pkgs.writeScript "start-physlock.sh" ''
+            #!${pkgs.bash}/bin/bash
+
+            ${pkgs.physlock}/bin/physlock -d ${optionalString cfg.disableSysRq "-s"} ${optionalString cfg.muteKernelMessages "-m"} ${optionalString (!cfg.displayIssue) "-z"} ${optionalString cfg.displayUser "-u"} ${optionalString (cfg.lockMessage != "") " -p $'${builtins.replaceStrings [ "\n" ] [ "\\n" ] cfg.lockMessage}'"}
+          '';
         };
       };
 
