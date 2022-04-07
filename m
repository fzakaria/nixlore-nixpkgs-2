From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/shellhub-agent: use new configuration variables
Date: Thu, 07 Apr 2022 21:43:41 +0000
Message-ID: <167775.patch.60158bfc22a5@nixpkgs.nixlore.dev>
In-Reply-To: <167775@nixpkgs.nixlore.dev>
References: <167775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167775/commits/60158bfc22a50d90919ee647b3a36e4f5f255428
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old variables still work but will eventually stop to be supported so
move to the new ones.

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 nixos/modules/services/networking/shellhub-agent.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index 7a92636b5e37..d4344272988a 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -68,9 +68,9 @@ in
         "time-sync.target"
       ];
 
-      environment.SERVER_ADDRESS = cfg.server;
-      environment.PRIVATE_KEY = cfg.privateKey;
-      environment.TENANT_ID = cfg.tenantId;
+      environment.SHELLHUB_SERVER_ADDRESS = cfg.server;
+      environment.SHELLHUB_PRIVATE_KEY = cfg.privateKey;
+      environment.SHELLHUB_TENANT_ID = cfg.tenantId;
 
       serviceConfig = {
         # The service starts sessions for different users.
