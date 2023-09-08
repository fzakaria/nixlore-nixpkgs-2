From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jupyterhub: add automatic migrations
Date: Fri, 08 Sep 2023 11:43:46 +0000
Message-ID: <254013.patch.9d932a4e3355@nixpkgs.nixlore.dev>
In-Reply-To: <254013@nixpkgs.nixlore.dev>
References: <254013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254013/commits/9d932a4e335525dd37117a049096a34e6f52a7a9
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/development/jupyterhub/default.nix       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
index cebc35a50476..b94c55f7a53b 100644
--- a/nixos/modules/services/development/jupyterhub/default.nix
+++ b/nixos/modules/services/development/jupyterhub/default.nix
@@ -179,6 +179,11 @@ in {
         Directory for jupyterhub state (token + database)
       '';
     };
+
+    automaticMigrations = mkEnableOption
+      (lib.mdDoc "automatic migrations for database schema and data") // {
+        default = true;
+      };
   };
 
   config = mkMerge [
@@ -196,6 +201,12 @@ in {
           StateDirectory = cfg.stateDirectory;
           WorkingDirectory = "/var/lib/${cfg.stateDirectory}";
         };
+
+        preStart = lib.mkBefore (
+          lib.optionalString cfg.automaticMigrations ''
+            ${cfg.jupyterhubEnv}/bin/jupyterhub upgrade-db --config ${jupyterhubConfig}
+          ''
+        );
       };
     })
   ];
