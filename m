From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Try simpler github-runner.nix
Date: Tue, 07 Jun 2022 10:17:42 +0000
Message-ID: <176691.patch.fc8fdb03a025@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/fc8fdb03a0255e1720bab16c01a5c5e8a9152ae1
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 3e0cefb8c26f..f9f3cc5befa1 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -8,21 +8,12 @@ with lib;
 
 let
   cfg = config.services.github-runner;
-  svcName = "github-runner";
-
 in
 
 {
   options.services.github-runner = import ./github-runner/options.nix args;
 
   config = mkIf cfg.enable {
-    warnings = optionals (isStorePath cfg.tokenFile) [
-      ''
-        `services.${svcName}.tokenFile` points to the Nix store and, therefore, is world-readable.
-        Consider using a path outside of the Nix store to keep the token private.
-      ''
-    ];
-
-    systemd.services.${svcName} = import ./github-runner/service.nix (args // { inherit svcName; });
+    services.github-runners.${cfg.name} = cfg;
   };
 }
