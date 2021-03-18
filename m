From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] nixos/github-runner: escape options used as shell arguments
Date: Thu, 18 Mar 2021 20:01:37 +0000
Message-ID: <116775.patch.64f4d4aa1b1f@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/64f4d4aa1b1f418abda7d6abb38bdc99c5277d13
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/github-runner.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index a22b411c2afe..da3f258befcb 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -172,7 +172,7 @@ in
             ];
             ownConfigTokens = writeScript "own-config-tokens" ''
               # Copy current and new token file to runtime dir and make it accessible to the service user
-              cp "${cfg.tokenFile}" "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
+              cp ${escapeShellArg cfg.tokenFile} "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
               chmod 600 "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
               chown "$USER" "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
 
@@ -211,12 +211,12 @@ in
                 RUNNER_ROOT="$STATE_DIRECTORY" ${pkgs.github-runner}/bin/config.sh \
                   --unattended \
                   --work "$RUNTIME_DIRECTORY" \
-                  --url '${cfg.url}' \
+                  --url ${escapeShellArg cfg.url} \
                   --token "$token" \
-                  --labels '${concatStringsSep "," cfg.extraLabels}' \
-                  --name '${cfg.name}' \
+                  --labels ${escapeShellArg (concatStringsSep "," cfg.extraLabels)} \
+                  --name ${escapeShellArg cfg.name} \
                   ${optionalString cfg.replace "--replace"} \
-                  ${optionalString (cfg.runnerGroup != null) "--runnergroup '${cfg.runnerGroup}'"}
+                  ${optionalString (cfg.runnerGroup != null) "--runnergroup ${escapeShellArg cfg.runnerGroup}"}
 
                 # Move the automatically created _diag dir to the logs dir
                 mkdir -p  "$STATE_DIRECTORY/_diag"
@@ -239,7 +239,7 @@ in
               ln -s "$STATE_DIRECTORY"/{${lib.concatStringsSep "," runnerCredFiles}} "$RUNTIME_DIRECTORY/"
             '';
           in
-          map (x: ''${x} "${stateDir}" "${runtimeDir}" "${logsDir}"'') [
+          map (x: "${x} ${escapeShellArgs [stateDir runtimeDir logsDir]}") [
             "+${ownConfigTokens}" # runs as root
             unconfigureRunner
             configureRunner
