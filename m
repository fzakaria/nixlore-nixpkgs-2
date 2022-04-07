From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/shellhub-agent: avoid code duplication for environment
Date: Thu, 07 Apr 2022 21:43:45 +0000
Message-ID: <167775.patch.d7a0f56c6a2a@nixpkgs.nixlore.dev>
In-Reply-To: <167775@nixpkgs.nixlore.dev>
References: <167775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167775/commits/d7a0f56c6a2a19c9e6a61716ce5315412b61c2f6
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 nixos/modules/services/networking/shellhub-agent.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index ce0a6d99927c..4ec59754bfb4 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -80,11 +80,13 @@ in
         "time-sync.target"
       ];
 
-      environment.SHELLHUB_SERVER_ADDRESS = cfg.server;
-      environment.SHELLHUB_PRIVATE_KEY = cfg.privateKey;
-      environment.SHELLHUB_TENANT_ID = cfg.tenantId;
-      environment.SHELLHUB_PREFERRED_HOSTNAME = cfg.preferredHostname;
-      environment.SHELLHUB_KEEPALIVE_INTERVAL = toString cfg.keepAliveInterval;
+      environment = {
+        SHELLHUB_SERVER_ADDRESS = cfg.server;
+        SHELLHUB_PRIVATE_KEY = cfg.privateKey;
+        SHELLHUB_TENANT_ID = cfg.tenantId;
+        SHELLHUB_KEEPALIVE_INTERVAL = toString cfg.keepAliveInterval;
+        SHELLHUB_PREFERRED_HOSTNAME = cfg.preferredHostname;
+      };
 
       serviceConfig = {
         # The service starts sessions for different users.
