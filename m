From: "Florian Praden" <florian@praden.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea: bugfix for gitea-dump service.
Date: Wed, 09 Aug 2023 10:04:15 +0000
Message-ID: <248116.patch.490ec79ac393@nixpkgs.nixlore.dev>
In-Reply-To: <248116@nixpkgs.nixlore.dev>
References: <248116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248116/commits/490ec79ac3930daa92d2ba7215b93e23c4c8f1ce
X-GitHub-Login: flopraden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Missing custom directory setup in gitea-dump service. Adding environment variable in gitea-dump service definition.
---
 nixos/modules/services/misc/gitea.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index ec88de6da3ba..f6ef2bb91910 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -666,6 +666,7 @@ in
          USER = cfg.user;
          HOME = cfg.stateDir;
          GITEA_WORK_DIR = cfg.stateDir;
+         GITEA_CUSTOM = cfg.customDir;
        };
 
        serviceConfig = {
