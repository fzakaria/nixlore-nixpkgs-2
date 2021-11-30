From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/github-runner: remove token before service start
Date: Tue, 30 Nov 2021 19:02:40 +0000
Message-ID: <148047.patch.f4b2e1b3b06c@nixpkgs.nixlore.dev>
In-Reply-To: <148047@nixpkgs.nixlore.dev>
References: <148047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148047/commits/f4b2e1b3b06ce3ab45260993f2c8b5451a27ce96
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An `ExecStartPre=` script copies the configured token to the
github-runner runtime directory to detect a configuration change to
trigger a new runner registration. After a runner registration, the
token is cleaned up. If, however, the configuration is unchanged, the
closing `ExecStartPre=` script did not delete the token in the runtime
directory. This commit causes the script to always delete the token
making it inaccessible to the main service process.
---
 nixos/modules/services/continuous-integration/github-runner.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 4a53221c912b..41b7403b4a24 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -195,6 +195,8 @@ in
               # Make the token inaccessible to the runner service user
               chmod 600 "$STATE_DIRECTORY/${currentConfigTokenFilename}"
               chown root:root "$STATE_DIRECTORY/${currentConfigTokenFilename}"
+              # If the runner was not (re)configured, the new token is not yet cleaned up
+              rm -f "$RUNTIME_DIRECTORY/${newConfigTokenFilename}"
             '';
             unconfigureRunner = writeScript "unconfigure" ''
               differs=
