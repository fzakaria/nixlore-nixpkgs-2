From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] nixos/github-runner: use types.path for `tokenFile` option
Date: Thu, 18 Mar 2021 20:01:36 +0000
Message-ID: <116775.patch.095f3772849c@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/095f3772849cc9b83f563d0cf0b5841d0f9488e3
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/continuous-integration/github-runner.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 9cf06b0c51b2..a22b411c2afe 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -37,7 +37,7 @@ in
     };
 
     tokenFile = mkOption {
-      type = types.str;
+      type = types.path;
       description = ''
         The full path to a file which contains the runner registration token.
         The file should contain exactly one line with the token without any newline.
