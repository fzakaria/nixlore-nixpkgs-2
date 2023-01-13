From: "Keith Bauson" <kwbauson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runner: allow adding custom runner name suffix
Date: Fri, 13 Jan 2023 20:30:07 +0000
Message-ID: <210576.patch.c02aa1b95875@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576/commits/c02aa1b95875223c77dc8496ae5d0676541fe3da
X-GitHub-Login: kwbauson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner.nix       | 4 +---
 .../continuous-integration/github-runner/options.nix        | 6 ++++--
 .../continuous-integration/github-runner/service.nix        | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 67e71659d6b7..147492dff26a 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -12,9 +12,7 @@ in
 
 {
   options.services.github-runner = import ./github-runner/options.nix (args // {
-    # Users don't need to specify options.services.github-runner.name; it will default
-    # to the hostname.
-    includeNameDefault = true;
+    includeNameDefault = false;
   });
 
   config = mkIf cfg.enable {
diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 6ce08aaaece8..6408bebf941b 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -58,11 +58,13 @@ with lib;
 
   name = let
     # Same pattern as for `networking.hostName`
-    baseType = types.strMatching "^$|^[[:alnum:]]([[:alnum:]_-]{0,61}[[:alnum:]])?$";
+    baseType = types.str;
   in mkOption {
     type = if includeNameDefault then baseType else types.nullOr baseType;
     description = lib.mdDoc ''
-      Name of the runner to configure. Defaults to the hostname.
+      Name of the runner to configure. Defaults to the hostname. This is not
+      shell escaped, so can run shell code or reference environment variables
+      for example, to generate unique names.
 
       Changing this option triggers a new runner registration.
     '';
diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index db9a19815ec1..ddb6ea3ecfbe 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -134,7 +134,7 @@ in
                 --work "$WORK_DIRECTORY"
                 --url ${escapeShellArg cfg.url}
                 --labels ${escapeShellArg (concatStringsSep "," cfg.extraLabels)}
-                --name ${escapeShellArg cfg.name}
+                ${optionalString (cfg.name != null) "--name ${cfg.name}"}
                 ${optionalString cfg.replace "--replace"}
                 ${optionalString (cfg.runnerGroup != null) "--runnergroup ${escapeShellArg cfg.runnerGroup}"}
                 ${optionalString cfg.ephemeral "--ephemeral"}
