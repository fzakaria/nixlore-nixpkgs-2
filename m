From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Tue, 10 Jan 2023 14:42:52 +0000
Message-ID: <203011.c1377383339@nixpkgs.nixlore.dev>
In-Reply-To: <203011@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#issuecomment-1377383339
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we'd need a way to do it without a vm
> 
> There's a `--check` option in the `nft` command.

(this is ontop of https://github.com/NixOS/nixpkgs/pull/207758)

it doesn't work without admin permissions. is there any other tool that can parse nftables?

````diff
diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 8d231087d0d..bf0b88ef78b 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -31,6 +31,19 @@ let
       name = mkDefault name;
     };
   };
+
+  writeRules = name: text:
+    pkgs.writeTextFile {
+      inherit name;
+      executable = true;
+      text = ''
+        #!${pkgs.nftables}/bin/nft -f
+        ${text}
+        '';
+      checkPhase = ''
+        ${pkgs.nftables}/bin/nft -c -f "$target"
+      '';
+    };
 in
 {
   ###### interface
@@ -210,8 +223,7 @@ in
       reloadIfChanged = true;
       serviceConfig = let
         enabledTables = filterAttrs (_: table: table.enable) cfg.tables;
-        deletionsScript = pkgs.writeScript "nftables-deletions" ''
-          #! ${pkgs.nftables}/bin/nft -f
+        deletionsScript = writeRules "nftables-deletions" ''
           ${if cfg.flushRuleset then "flush ruleset"
             else concatStringsSep "\n" (mapAttrsToList (_: table: ''
               table ${table.family} ${table.name}
@@ -220,8 +232,7 @@ in
           ${cfg.extraDeletions}
         '';
         deletionsScriptVar = "/var/lib/nftables/deletions.nft";
-        rulesScript = pkgs.writeScript "nftables-rules" ''
-          #! ${pkgs.nftables}/bin/nft -f
+        rulesScript = writeRules "nftables-rules" ''
           # previous deletions, if any
           include "${deletionsScriptVar}"
           # current deletions
```
