From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] nixos/github-runner: use specifier to get abs runtime path
Date: Thu, 18 Mar 2021 20:01:29 +0000
Message-ID: <116775.patch.fcfa809fe6c2@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/fcfa809fe6c232d14fa53910b6cf32f951229987
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 55be2092b02e..944be68d0dbe 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -3,9 +3,10 @@ with lib;
 let
   cfg = config.services.github-runner;
   svcName = "github-runner";
+  systemdUser = "${svcName}-${cfg.name}";
   systemdDir = "${svcName}/${cfg.name}";
-  systemdUser = "${svcName}-${cfg.user}";
-  runnerRoot = "/run/${systemdDir}"; # RuntimeDirectory=
+  # %t: Runtime directory root (usually /run); see systemd.unit(5)
+  runtimeDir = "%t/${systemdDir}";
 in
 {
   options.services.github-runner = {
@@ -111,8 +112,8 @@ in
       after = [ "network.target" ];
 
       environment = {
-        HOME = runnerRoot;
-        RUNNER_ROOT = runnerRoot;
+        HOME = runtimeDir;
+        RUNNER_ROOT = runtimeDir;
       };
 
       path = (with pkgs; [
@@ -241,7 +242,7 @@ in
         # Home of persistent runner data, e.g., credentials
         StateDirectory = [ systemdDir ];
         StateDirectoryMode = "0700";
-        WorkingDirectory = runnerRoot;
+        WorkingDirectory = runtimeDir;
 
         # By default, use a dynamically allocated user
         DynamicUser = true;
