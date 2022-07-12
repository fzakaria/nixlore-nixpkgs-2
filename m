From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 10:41:32 +0000
Message-ID: <181009.c1181603230@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181603230
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that branch has significantly more changes over `main` than we made. we did this:
```patch
diff --git a/flake.nix b/flake.nix
index 4fa042b..ffab024 100644
--- a/flake.nix
+++ b/flake.nix
@@ -152,6 +152,7 @@
               (./machines + "/${x}/configuration.nix")
               { imports = builtins.attrValues self.nixosModules; }
               home-manager.nixosModules.home-manager
+              restic-exporter.nixosModules.default
             ];
           };
         })
diff --git a/modules/monitoring/metrics.nix b/modules/monitoring/metrics.nix
index 8da996b..4ffd8fc 100644
--- a/modules/monitoring/metrics.nix
+++ b/modules/monitoring/metrics.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, config, restic-exporter, ... }:
+{ lib, pkgs, config, ... }:
 with lib;
 let cfg = config.pinpox.metrics;
 in
@@ -20,8 +20,6 @@ in
     enable = mkEnableOption "prometheus blackbox-exporter metrics collection";
   };
 
-  imports = [ restic-exporter.nixosModules.default ];
-
   config = {
 
     services.restic-exporter = {
```

looks like you added another specialArgs module somewhere?
