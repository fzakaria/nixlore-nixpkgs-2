From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] nixos/github-runner: wait for network-online.target
Date: Thu, 18 Mar 2021 20:01:38 +0000
Message-ID: <116775.patch.a68dac1e9938@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/a68dac1e993891b945176651d9eb31c1f844d5e5
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index da3f258befcb..9627b723f8f1 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -112,8 +112,8 @@ in
       description = "GitHub Actions runner";
 
       wantedBy = [ "multi-user.target" ];
-
-      after = [ "network.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network.target" "network-online.target" ];
 
       environment = {
         HOME = runtimeDir;
@@ -239,7 +239,7 @@ in
               ln -s "$STATE_DIRECTORY"/{${lib.concatStringsSep "," runnerCredFiles}} "$RUNTIME_DIRECTORY/"
             '';
           in
-          map (x: "${x} ${escapeShellArgs [stateDir runtimeDir logsDir]}") [
+          map (x: "${x} ${escapeShellArgs [ stateDir runtimeDir logsDir ]}") [
             "+${ownConfigTokens}" # runs as root
             unconfigureRunner
             configureRunner
