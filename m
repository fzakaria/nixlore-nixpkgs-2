From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] nixos/github-runner: use hostname as default for option `name`
Date: Thu, 18 Mar 2021 20:01:30 +0000
Message-ID: <116775.patch.9dcd2ec516fc@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/9dcd2ec516fcf30f1c34afe4122a82306da5ef62
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until now, the runner registration did not set the `--name` argument if
the configuration option was `null`, the default for the option.
According to GitHub's documentation, this instructs the registration
script to use the machine's hostname.

This commit causes the registration to always pass the `--name` argument
to the runner configuration script. The option now defaults to
`networking.hostName` which should be always set on NixOS.

This change becomes necessary as the systemd service name includes the
name of the runner since fcfa809 and, hence, expects it to be set. Thus,
an unset `name` option leads to an error.
---
 .../services/continuous-integration/github-runner.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 944be68d0dbe..29226a273c48 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -46,14 +46,14 @@ in
     };
 
     name = mkOption {
-      type = types.nullOr types.str;
+      type = types.strMatching "^$|^[[:alnum:]]([[:alnum:]_-]{0,61}[[:alnum:]])?$";
       description = ''
         Name of the runner to configure. Defaults to the hostname.
 
         Changing this option triggers a new runner registration.
       '';
       example = "nixos";
-      default = null;
+      default = config.networking.hostName;
     };
 
     runnerGroup = mkOption {
@@ -200,7 +200,7 @@ in
                   --url '${cfg.url}' \
                   --token "$token" \
                   --labels '${concatStringsSep "," cfg.extraLabels}' \
-                  ${optionalString (cfg.name != null) "--name '${cfg.name}'"} \
+                  --name '${cfg.name}' \
                   ${optionalString cfg.replace "--replace"} \
                   ${optionalString (cfg.runnerGroup != null) "--runnergroup '${cfg.runnerGroup}'"}
 
