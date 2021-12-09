From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: force the user to set system.stateVersion
Date: Thu, 09 Dec 2021 16:19:14 +0000
Message-ID: <149877.patch.5343839b2961@nixpkgs.nixlore.dev>
In-Reply-To: <149877@nixpkgs.nixlore.dev>
References: <149877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149877/commits/5343839b2961c8a7ff232a1c9225e408dc049286
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The argument for introducing `system.stateVersion` was that some data
that lives on disk, like the postgres database, would change shape
depending on which release of NixOS the user was using.

If the default is always the current version, it can lead to unwanted
breakages. It's better to fail the evaluation and force the user to set
something.
---
 nixos/modules/misc/version.nix | 2 +-
 nixos/release.nix              | 9 ++++++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 8f246a9278b7..7d644757627f 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -52,7 +52,7 @@ in
 
     stateVersion = mkOption {
       type = types.str;
-      default = cfg.release;
+      default = throw "system.stateVersion needs to be set. Use the value of the current release.";
       description = ''
         Every once in a while, a new NixOS release may change
         configuration defaults in a way incompatible with stateful
diff --git a/nixos/release.nix b/nixos/release.nix
index 6b7564a9b972..4ad34cf2a10c 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -26,14 +26,16 @@ let
       };
     };
   allTests =
-    foldAttrs recursiveUpdate {} (map allTestsForSystem supportedSystems);
+    foldAttrs recursiveUpdate { } (map allTestsForSystem supportedSystems);
 
   pkgs = import ./.. { system = "x86_64-linux"; };
 
 
   versionModule =
-    { system.nixos.versionSuffix = versionSuffix;
+    {
+      system.nixos.versionSuffix = versionSuffix;
       system.nixos.revision = nixpkgs.rev or nixpkgs.shortRev;
+      system.stateVersion = mkForce "21.04";
     };
 
   makeModules = module: rest: [ configuration versionModule module rest ];
@@ -92,9 +94,10 @@ let
   buildFromConfig = module: sel: forAllSystems (system: hydraJob (sel (import ./lib/eval-config.nix {
     inherit system;
     modules = makeModules module
-      ({ ... }:
+      ({ config, ... }:
       { fileSystems."/".device  = mkDefault "/dev/sda1";
         boot.loader.grub.device = mkDefault "/dev/sda";
+        system.stateVersion = mkDefault config.system.version;
       });
   }).config));
 
