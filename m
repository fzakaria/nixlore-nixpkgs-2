From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] nixos/github-runner: let systemd choose the user/group
Date: Thu, 18 Mar 2021 20:01:34 +0000
Message-ID: <116775.patch.a37e84eaa122@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/a37e84eaa122e9a8358a9b005a0e08c1780bb023
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User and group naming restrictions are a complex topic [1] that I don't
even want to touch. Let systemd figure out the username and group and
reference it in our scripts through the USER environment variable.

[1] https://systemd.io/USER_NAMES/
---
 .../services/continuous-integration/github-runner.nix  | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index fafcfff8a21b..468ede29323e 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -3,8 +3,6 @@ with lib;
 let
   cfg = config.services.github-runner;
   svcName = "github-runner";
-  systemdUser = "${svcName}-${cfg.name}";
-
   systemdDir = "${svcName}/${cfg.name}";
   # %t: Runtime directory root (usually /run); see systemd.unit(5)
   runtimeDir = "%t/${systemdDir}";
@@ -152,7 +150,7 @@ in
             # to contain more than one directory. This causes systemd to set the respective
             # environment variables with the path of all of the given directories, separated
             # by a colon.
-            writeScript = name: lines: pkgs.writeShellScript "${systemdUser}-${name}.sh" ''
+            writeScript = name: lines: pkgs.writeShellScript "${svcName}-${name}.sh" ''
               set -euo pipefail
 
               STATE_DIRECTORY="$1"
@@ -175,12 +173,12 @@ in
               # Copy current and new token file to runtime dir and make it accessible to the service user
               cp "${cfg.tokenFile}" "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
               chmod 600 "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
-              chown ${User}:${Group} "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
+              chown "$USER" "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
 
               if [[ -e "$STATE_DIRECTORY/${currentConfigTokenFilename}" ]]; then
                 cp "$STATE_DIRECTORY/${currentConfigTokenFilename}" "$RUNTIME_DIRECTORY/${currentConfigTokenFilename}"
                 chmod 600 "$RUNTIME_DIRECTORY/${currentConfigTokenFilename}"
-                chown ${User}:${Group} "$RUNTIME_DIRECTORY/${currentConfigTokenFilename}"
+                chown "$USER" "$RUNTIME_DIRECTORY/${currentConfigTokenFilename}"
               fi
             '';
             disownConfigTokens = writeScript "disown-config-tokens" ''
@@ -259,8 +257,6 @@ in
 
         # By default, use a dynamically allocated user
         DynamicUser = true;
-        User = systemdUser;
-        Group = User;
 
         KillMode = "process";
         KillSignal = "SIGTERM";
