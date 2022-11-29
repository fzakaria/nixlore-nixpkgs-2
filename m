From: "Rvfg" <i@rvf6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nftables: add option to not drop the whole ruleset
Date: Tue, 29 Nov 2022 14:15:34 +0000
Message-ID: <203606.patch.76f62205161c@nixpkgs.nixlore.dev>
In-Reply-To: <203606@nixpkgs.nixlore.dev>
References: <203606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203606/commits/76f62205161cc539a096f40f53009c9e732d9637
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/nftables.nix  | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index d2d7543e8cf3..2c3abbb28640 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -82,18 +82,27 @@ in
         '';
     };
     networking.nftables.rulesetFile = mkOption {
-      type = types.path;
-      default = pkgs.writeTextFile {
-        name = "nftables-rules";
-        text = cfg.ruleset;
-      };
-      defaultText = literalMD ''a file with the contents of {option}`networking.nftables.ruleset`'';
+      type = types.nullOr types.path;
+      default = null;
       description =
         lib.mdDoc ''
           The ruleset file to be used with nftables.  Should be in a format that
           can be loaded using "nft -f".  The ruleset is updated atomically.
         '';
     };
+    networking.nftables.stopRuleset = mkOption {
+      type = types.lines;
+      default = "flush ruleset";
+      example = ''
+        table inet nixos_fw
+        delete table inet nixos_fw
+      '';
+      description =
+        lib.mdDoc ''
+          The ruleset to clear ruleset/tables/chains on stop and reload.
+          Should be in a format that can be loaded using "/bin/nft -f".
+        '';
+    };
   };
 
   ###### implementation
@@ -113,17 +122,21 @@ in
       wantedBy = [ "multi-user.target" ];
       reloadIfChanged = true;
       serviceConfig = let
+        stopRulesScript = pkgs.writeScript "nftables-stopRules" ''
+          #! ${pkgs.nftables}/bin/nft -f
+          ${cfg.stopRuleset}
+        '';
         rulesScript = pkgs.writeScript "nftables-rules" ''
           #! ${pkgs.nftables}/bin/nft -f
-          flush ruleset
-          include "${cfg.rulesetFile}"
+          include "${stopRulesScript}"
+          ${if cfg.rulesetFile != null then ''include "${cfg.rulesetFile}"'' else cfg.ruleset}
         '';
       in {
         Type = "oneshot";
         RemainAfterExit = true;
         ExecStart = rulesScript;
         ExecReload = rulesScript;
-        ExecStop = "${pkgs.nftables}/bin/nft flush ruleset";
+        ExecStop = stopRulesScript;
       };
     };
   };
