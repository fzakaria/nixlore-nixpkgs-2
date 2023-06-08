From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ci: Split `mkdir` mode into `chmod` command for clarity
Date: Thu, 08 Jun 2023 22:14:11 +0000
Message-ID: <236747.patch.d6147a307f4f@nixpkgs.nixlore.dev>
In-Reply-To: <236747@nixpkgs.nixlore.dev>
References: <236747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236747/commits/d6147a307f4f406ff94916bef397cdc8fd0a0e97
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by ShellCheck
<https://github.com/koalaman/shellcheck/wiki/SC2174>.
---
 .../buildkite-agents.nix                      |  3 ++-
 .../continuous-integration/gitlab-runner.nix  | 27 ++++++++++++-------
 .../continuous-integration/hydra/default.nix  | 12 ++++++---
 3 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 7c8f77580ff6..f50f742517c3 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -238,7 +238,8 @@ in
           tagsStr = lib.concatStringsSep "," (lib.mapAttrsToList tagStr cfg.tags);
         in
           optionalString (cfg.privateSshKeyPath != null) ''
-            mkdir -m 0700 -p "${sshDir}"
+            mkdir -p "${sshDir}"
+            chmod 0700 "${sshDir}"
             install -m600 "${toString cfg.privateSshKeyPath}" "${sshDir}/id_rsa"
           '' + ''
             cat > "${cfg.dataDir}/buildkite-agent.cfg" <<EOF
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
index 53f39f40daa5..9d8a1c34829e 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner.nix
@@ -229,15 +229,24 @@ in {
             ];
             dockerDisableCache = true;
             preBuildScript = pkgs.writeScript "setup-container" '''
-              mkdir -p -m 0755 /nix/var/log/nix/drvs
-              mkdir -p -m 0755 /nix/var/nix/gcroots
-              mkdir -p -m 0755 /nix/var/nix/profiles
-              mkdir -p -m 0755 /nix/var/nix/temproots
-              mkdir -p -m 0755 /nix/var/nix/userpool
-              mkdir -p -m 1777 /nix/var/nix/gcroots/per-user
-              mkdir -p -m 1777 /nix/var/nix/profiles/per-user
-              mkdir -p -m 0755 /nix/var/nix/profiles/per-user/root
-              mkdir -p -m 0700 "$HOME/.nix-defexpr"
+              mkdir -p /nix/var/log/nix/drvs
+              chmod 0755 /nix/var/log/nix/drvs
+              mkdir -p /nix/var/nix/gcroots
+              chmod 0755 /nix/var/nix/gcroots
+              mkdir -p /nix/var/nix/profiles
+              chmod 0755 /nix/var/nix/profiles
+              mkdir -p /nix/var/nix/temproots
+              chmod 0755 /nix/var/nix/temproots
+              mkdir -p /nix/var/nix/userpool
+              chmod 0755 /nix/var/nix/userpool
+              mkdir -p /nix/var/nix/gcroots/per-user
+              chmod 1777 /nix/var/nix/gcroots/per-user
+              mkdir -p /nix/var/nix/profiles/per-user
+              chmod 1777 /nix/var/nix/profiles/per-user
+              mkdir -p /nix/var/nix/profiles/per-user/root
+              chmod 0755 /nix/var/nix/profiles/per-user/root
+              mkdir -p "$HOME/.nix-defexpr"
+              chmod 0700 "$HOME/.nix-defexpr"
 
               . ''${pkgs.nix}/etc/profile.d/nix.sh
 
diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 83078706fcae..51769b720441 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -306,12 +306,16 @@ in
 
           ln -sf ${hydraConf} ${baseDir}/hydra.conf
 
-          mkdir -m 0700 -p ${baseDir}/www
+          mkdir -p ${baseDir}/www
+          chmod 0700 ${baseDir}/www
           chown hydra-www:hydra ${baseDir}/www
 
-          mkdir -m 0700 -p ${baseDir}/queue-runner
-          mkdir -m 0750 -p ${baseDir}/build-logs
-          mkdir -m 0750 -p ${baseDir}/runcommand-logs
+          mkdir -p ${baseDir}/queue-runner
+          chmod 0700 ${baseDir}/queue-runner
+          mkdir -p ${baseDir}/build-logs
+          chmod 0750 ${baseDir}/build-logs
+          mkdir -p ${baseDir}/runcommand-logs
+          chmod 0750 ${baseDir}/runcommand-logs
           chown hydra-queue-runner.hydra \
             ${baseDir}/queue-runner \
             ${baseDir}/build-logs \
