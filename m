From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Update nixos/modules/services/continuous-integration/github-runner.nix
Date: Tue, 07 Jun 2022 10:17:40 +0000
Message-ID: <176691.patch.cf1b95298849@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/cf1b9529884999621a9cf06036df8fba4aee99b3
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Haupert <mail@vincent-haupert.de>
---
 nixos/modules/services/continuous-integration/github-runner.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 1b435b019215..3e0cefb8c26f 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -18,7 +18,7 @@ in
   config = mkIf cfg.enable {
     warnings = optionals (isStorePath cfg.tokenFile) [
       ''
-        `services.${svgName}.tokenFile` points to the Nix store and, therefore, is world-readable.
+        `services.${svcName}.tokenFile` points to the Nix store and, therefore, is world-readable.
         Consider using a path outside of the Nix store to keep the token private.
       ''
     ];
