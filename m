From: "Gabriel Simmer" <g@gmem.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/n8n: correct configuration, webhookUrl type
Date: Wed, 05 Jul 2023 22:17:10 +0000
Message-ID: <241783.patch.674de7c28733@nixpkgs.nixlore.dev>
In-Reply-To: <241783@nixpkgs.nixlore.dev>
References: <241783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241783/commits/674de7c2873375a99166ee5e49fed017804eed17
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised in NixOS#240189 I made some minor errors in the service definition.
---
 nixos/modules/services/misc/n8n.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
index c72ed106f2d9..2af37fba910a 100644
--- a/nixos/modules/services/misc/n8n.nix
+++ b/nixos/modules/services/misc/n8n.nix
@@ -27,7 +27,7 @@ in
     };
 
     webhookUrl = mkOption {
-      type = types.string;
+      type = types.str;
       default = "";
       description = lib.mdDoc ''
         WEBHOOK_URL for n8n, in case we're running behind a reverse proxy.
@@ -53,7 +53,7 @@ in
         N8N_USER_FOLDER = "/var/lib/n8n";
         HOME = "/var/lib/n8n";
         N8N_CONFIG_FILES = "${configFile}";
-        WEBHOOK_URL = "${webhookUrl}";
+        WEBHOOK_URL = "${cfg.webhookUrl}";
 
         # Don't phone home
         N8N_DIAGNOSTICS_ENABLED = "false";
