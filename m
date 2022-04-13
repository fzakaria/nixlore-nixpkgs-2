From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/shellhub-agent: allow setting the keepAliveInterval
Date: Wed, 13 Apr 2022 19:00:48 +0000
Message-ID: <168518.patch.4368876891ec@nixpkgs.nixlore.dev>
In-Reply-To: <168518@nixpkgs.nixlore.dev>
References: <168518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168518/commits/4368876891ec501333acb572c8fa3f178fdb281a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit 6729653309e636401ea880acffa17866f18f320d)
---
 nixos/modules/services/networking/shellhub-agent.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index d4344272988a..fa237a44d69f 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -23,6 +23,16 @@ in
         '';
       };
 
+      keepAliveInterval = mkOption {
+        type = types.int;
+        default = 30;
+        description = ''
+          Determine the interval to send the keep alive message to
+          the server. This has a direct impact of the bandwidth
+          used by the device.
+        '';
+      };
+
       tenantId = mkOption {
         type = types.str;
         example = "ba0a880c-2ada-11eb-a35e-17266ef329d6";
@@ -71,6 +81,7 @@ in
       environment.SHELLHUB_SERVER_ADDRESS = cfg.server;
       environment.SHELLHUB_PRIVATE_KEY = cfg.privateKey;
       environment.SHELLHUB_TENANT_ID = cfg.tenantId;
+      environment.SHELLHUB_KEEPALIVE_INTERVAL = toString cfg.keepAliveInterval;
 
       serviceConfig = {
         # The service starts sessions for different users.
