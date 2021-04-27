From: "Ashlynn Anderson" <aanderson@kato.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/self-deploy: fixups
Date: Tue, 27 Apr 2021 21:38:46 +0000
Message-ID: <120940.patch.9a80f2625d73@nixpkgs.nixlore.dev>
In-Reply-To: <120940@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940/commits/9a80f2625d732c783e634c5ed1dcc64f05941f54
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
 - Correct `services.self-deploy.branch` description
 - Use `systemd.services.<name>.restartIfChanged`
 - Switch to using empty git repo and fetching without adding remote
 - Move `systemctl reboot` to after cleanup tasks
---
 nixos/modules/services/system/self-deploy.nix | 25 +++++++------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index c88ca0ad8d80..921c23b8a9a6 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -99,8 +99,9 @@ in {
       description = ''
       Branch to track
 
-      You can also specify a revision or tag, too, if you want to pin this
-      machine to a specific commit.
+      Technically speaking any ref can be specified here, as this is
+      passed directly to a `git fetch`, but for the use-case of
+      continuous deployment you're likely to want to specify a branch.
       '';
     };
 
@@ -129,27 +130,19 @@ in {
       environment.GIT_SSH_COMMAND = lib.mkIf (!(isNull cfg.sshKeyFile))
         "${pkgs.openssh}/bin/ssh -i ${lib.escapeShellArg cfg.sshKeyFile}";
 
-      serviceConfig.X-RestartIfChanged = false;
+      restartIfChanged = false;
 
       path = with pkgs; [
         git nix systemd
       ];
 
       script = ''
-      if [ ! -e ${workingDirectory} ]; then
-        mkdir --parents ${workingDirectory}
-      fi
-
       if [ ! -e ${repositoryDirectory} ]; then
-        git clone ${lib.cli.toGNUCommandLineShell {} {
-          local = (isPathType cfg.repository);
-        }} ${lib.escapeShellArg cfg.repository} ${repositoryDirectory}
+        mkdir --parents ${repositoryDirectory}
+        git init ${repositoryDirectory}
       fi
 
-      # Ensure that if cfg.repository is changed, origin is updated
-      ${gitWithRepo} remote set-url origin ${lib.escapeShellArg cfg.repository}
-
-      ${gitWithRepo} fetch origin ${lib.escapeShellArg cfg.branch}
+      ${gitWithRepo} fetch ${lib.escapeShellArg cfg.repository} ${lib.escapeShellArg cfg.branch}
 
       ${gitWithRepo} checkout FETCH_HEAD
 
@@ -163,11 +156,11 @@ in {
 
       ${outPath}/bin/switch-to-configuration ${cfg.switchCommand}
 
-      ${lib.optionalString (cfg.switchCommand == "boot") "systemctl reboot"}
-
       rm ${outPath}
 
       ${gitWithRepo} gc --prune=all
+
+      ${lib.optionalString (cfg.switchCommand == "boot") "systemctl reboot"}
       '';
     };
   };
