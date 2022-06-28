From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/gitlab: Use pkgs.formats.yaml for extraConfig
Date: Tue, 28 Jun 2022 18:42:23 +0000
Message-ID: <179471.patch.fc4be4e63746@nixpkgs.nixlore.dev>
In-Reply-To: <179471@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471/commits/fc4be4e63746dd91827f0373f10b961c147438b3
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index d278b571a641..7eb2aa665862 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -165,6 +165,8 @@ let
     };
   };
 
+  configWithSecrets = yaml.configWithSecrets "${cfg.statePath}/config/gitlab.yml" gitlabConfig;
+
   gitlabEnv = cfg.packages.gitlab.gitlabEnv // {
     HOME = "${cfg.statePath}/home";
     PUMA_PATH = "${cfg.statePath}/";
@@ -1354,10 +1356,7 @@ in {
               ''
             }
 
-            ${utils.genJqSecretsReplacementSnippet
-                gitlabConfig
-                "${cfg.statePath}/config/gitlab.yml"
-            }
+            ${configWithSecrets.creationScript}
 
             rm -f '${cfg.statePath}/config/secrets.yml'
 
@@ -1378,7 +1377,7 @@ in {
 
           git config --global core.autocrlf "input"
         '';
-      };
+      } // configWithSecrets.systemdServiceConfig;
     };
 
     systemd.services.gitlab-db-config = {
