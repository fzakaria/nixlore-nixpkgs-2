From: "Sebastien Bourdeauducq" <sb@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] hydra: create runcommand-logs directory
Date: Tue, 14 Jun 2022 22:30:44 +0000
Message-ID: <177690.patch.0a2e00bc7895@nixpkgs.nixlore.dev>
In-Reply-To: <177690@nixpkgs.nixlore.dev>
References: <177690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177690/commits/0a2e00bc7895d3c5cb18ec56ab4fcc86fa386ce5
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa15c27bcc81578d093649ab33ad1abba1d4ed68)
---
 .../services/continuous-integration/hydra/default.nix       | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 9440382e66a1..87806d48e89f 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -310,7 +310,11 @@ in
 
           mkdir -m 0700 -p ${baseDir}/queue-runner
           mkdir -m 0750 -p ${baseDir}/build-logs
-          chown hydra-queue-runner:hydra ${baseDir}/queue-runner ${baseDir}/build-logs
+          mkdir -m 0750 -p ${baseDir}/runcommand-logs
+          chown hydra-queue-runner.hydra \
+            ${baseDir}/queue-runner \
+            ${baseDir}/build-logs \
+            ${baseDir}/runcommand-logs
 
           ${optionalString haveLocalDB ''
             if ! [ -e ${baseDir}/.db-created ]; then
