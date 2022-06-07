From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Set runner name to attr name for github-runners.${name}
Date: Tue, 07 Jun 2022 10:17:43 +0000
Message-ID: <176691.patch.2c099d1a143e@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/2c099d1a143e7fd5a573a1f4c4288b290383dd46
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner.nix  |  2 +-
 .../continuous-integration/github-runner/options.nix   |  8 +++++++-
 .../services/continuous-integration/github-runners.nix | 10 +++++-----
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index f9f3cc5befa1..5535044409ac 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -11,7 +11,7 @@ let
 in
 
 {
-  options.services.github-runner = import ./github-runner/options.nix args;
+  options.services.github-runner = import ./github-runner/options.nix (args // { includeNameDefault = true; });
 
   config = mkIf cfg.enable {
     services.github-runners.${cfg.name} = cfg;
diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 8cb1999a63f9..e021127a979b 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{ config
+, lib
+, pkgs
+, includeNameDefault
+, ...
+}:
 
 with lib;
 
@@ -59,6 +64,7 @@ with lib;
       Changing this option triggers a new runner registration.
     '';
     example = "nixos";
+  } // lib.optionalAttrs includeNameDefault {
     default = config.networking.hostName;
     defaultText = literalExpression "config.networking.hostName";
   };
diff --git a/nixos/modules/services/continuous-integration/github-runners.nix b/nixos/modules/services/continuous-integration/github-runners.nix
index 7160e1cbc156..c41e99ccfe5a 100644
--- a/nixos/modules/services/continuous-integration/github-runners.nix
+++ b/nixos/modules/services/continuous-integration/github-runners.nix
@@ -14,7 +14,7 @@ in
 {
   options.services.github-runners = mkOption {
     default = {};
-    type = with types; attrsOf (submodule { options = import ./github-runner/options.nix args; });
+    type = with types; attrsOf (submodule { options = import ./github-runner/options.nix (args // { includeNameDefault = false; }); });
     example = {
       runner1 = {
         enable = true;
@@ -36,15 +36,15 @@ in
   };
 
   config = {
-    systemd.services = flip mapAttrs' cfg (n: v:
+    systemd.services = flip mapAttrs' cfg (name: v:
       let
-        svcName = "github-runner-${n}";
+        svcName = "github-runner-${name}";
       in
         nameValuePair svcName
         (import ./github-runner/service.nix (args // {
           inherit svcName;
-          cfg = v;
-          systemdDir = "github-runner/${n}";
+          cfg = v // { inherit name; };
+          systemdDir = "github-runner/${name}";
         }))
     );
   };
