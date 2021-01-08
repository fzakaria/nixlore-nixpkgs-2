From: "Martin Potier" <martin.potier@marvid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: make check for docker-image option with machine too
Date: Fri, 08 Jan 2021 10:51:00 +0000
Message-ID: <108762.patch.b043bfbbc0b4@nixpkgs.nixlore.dev>
In-Reply-To: <108762@nixpkgs.nixlore.dev>
References: <108762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108762/commits/b043bfbbc0b444968b665a1fa815e55a2f0b0abe
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "docker+machine" executor requires setting docker-image too. If not,
it will fail with:

  PANIC: The docker-image needs to be entered

Since the docker-image argument was tied with the docker executor, this
would fail everytime when attempting to use docker+machine.
---
 .../services/continuous-integration/gitlab-runner.nix       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
index c358a5db77c2..0769aeaa8484 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner.nix
@@ -66,6 +66,12 @@ let
             ++ optional service.debugTraceDisabled
             "--debug-trace-disabled"
             ++ map (e: "--env ${escapeShellArg e}") (mapAttrsToList (name: value: "${name}=${value}") service.environmentVariables)
+            ++ optionals (service.executor == "docker+machine") (
+              assert (
+                assertMsg (service.dockerImage != null)
+                  "dockerImage option is required for docker+machine executor (${name})");
+              [ "--docker-image ${service.dockerImage}" ]
+            )
             ++ optionals (service.executor == "docker") (
               assert (
                 assertMsg (service.dockerImage != null)
