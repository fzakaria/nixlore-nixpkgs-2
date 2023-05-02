From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hercules-ci-agent: increase stack limit
Date: Tue, 02 May 2023 11:44:06 +0000
Message-ID: <229464.patch.7675a8298fc1@nixpkgs.nixlore.dev>
In-Reply-To: <229464@nixpkgs.nixlore.dev>
References: <229464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229464/commits/7675a8298fc1254ed262fdefc2577fab9e71f4c0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/hercules-ci/hercules-ci-agent/pull/451 for context

(cherry picked from commit 301d6bb9c22fb2ecf410f6b932979b9831711591)
---
 .../continuous-integration/hercules-ci-agent/default.nix       | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
index ef1933e12284..e28493ce7767 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
@@ -35,6 +35,9 @@ in
         ExecStartPre = testCommand;
         Restart = "on-failure";
         RestartSec = 120;
+
+        LimitSTACK = 256 * 1024 * 1024;
+        OOMPolicy = "continue";
       };
     };
 
