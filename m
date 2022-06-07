From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Get rid of DynamicUser flag
Date: Tue, 07 Jun 2022 10:17:35 +0000
Message-ID: <176691.patch.327e05c38299@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/327e05c382991496e37ddb40a5044b8be2a80f99
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner/service.nix  | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index 16bb75a56a57..eb1f9caddae1 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -181,9 +181,6 @@ with lib;
       "${stateDir}/${currentConfigTokenFilename}"
     ];
 
-    # By default, use a dynamically allocated user
-    DynamicUser = true;
-
     KillSignal = "SIGINT";
 
     # Hardening (may overlap with DynamicUser=)
