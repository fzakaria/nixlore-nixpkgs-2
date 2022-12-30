From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Fri, 30 Dec 2022 06:56:10 +0000
Message-ID: <207758.c1367757016@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1367757016
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can `include "/var/lib/nftables/*"` in the generated ruleset and save deletions to `deletions.nft` in `ExecStartPost` and `ExecReload`.
```diff
diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 895273a9611..99d6546e816 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -191,12 +191,19 @@ in
       reloadIfChanged = true;
       serviceConfig = let
         enabledTables = filterAttrs (_: table: table.enable) cfg.tables;
+        deletionsScript = pkgs.writeScript "nftables-deletions" ''
+          #! ${pkgs.nftables}/bin/nft -f
+          ${if cfg.flushRuleset then "flush ruleset"
+            else concatStringsSep "\n" (mapAttrsToList (_: table: ''
+              table ${table.family} ${table.name}
+              delete table ${table.family} ${table.name}
+            '') enabledTables)}
+        '';
         rulesScript = pkgs.writeScript "nftables-rules" ''
           #! ${pkgs.nftables}/bin/nft -f
-          ${optionalString cfg.flushRuleset "flush ruleset"}
+          include "/var/lib/nftables/*"
+          include "${deletionsScript}"
           ${concatStringsSep "\n" (mapAttrsToList (_: table: ''
-            table ${table.family} ${table.name}
-            delete table ${table.family} ${table.name}
             table ${table.family} ${table.name} {
               ${table.content}
             }
@@ -205,16 +212,17 @@ in
             include "${cfg.rulesetFile}"
           '' else cfg.ruleset}
         '';
+        saveDeletionsScript = pkgs.writeShellScript "nftables-save-deletions" ''
+          cp ${deletionsScript} /var/lib/nftables/deletions.nft
+        '';
       in {
         Type = "oneshot";
         RemainAfterExit = true;
         ExecStart = rulesScript;
-        ExecReload = rulesScript;
-        ExecStop = "${pkgs.nftables}/bin/nft ${
-          if cfg.flushRuleset then "flush ruleset"
-          else escapeShellArg (concatStringsSep "; " (
-            mapAttrsToList (_: table: "delete table ${table.family} ${table.name}") enabledTables
-          ))}";
+        ExecStartPost = saveDeletionsScript;
+        ExecReload = [ rulesScript saveDeletionsScript ];
+        ExecStop = deletionsScript;
+        StateDirectory = "nftables";
       };
     };
   };
```
