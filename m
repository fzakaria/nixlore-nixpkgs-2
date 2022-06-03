From: "Sebastien Bourdeauducq" <sb@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: create runcommand-logs directory
Date: Fri, 03 Jun 2022 00:46:44 +0000
Message-ID: <176027.patch.aa15c27bcc81@nixpkgs.nixlore.dev>
In-Reply-To: <176027@nixpkgs.nixlore.dev>
References: <176027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176027/commits/aa15c27bcc81578d093649ab33ad1abba1d4ed68
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
