From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] nixos/sourcehut: use schema.sql instead of initdb
Date: Wed, 23 Nov 2022 23:02:15 +0000
Message-ID: <202608.patch.cd9c2f62d5ff@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/cd9c2f62d5ff8976ec12a4d0c0f223af0d2c93d4
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the services now supply schema.sql files. The old initdb scripts
result in incorrect database setups. Also see
https://man.sr.ht/configuration.md#databases
---
 nixos/modules/services/misc/sourcehut/service.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
index ce014a097b4c..b65dd9c32db8 100644
--- a/nixos/modules/services/misc/sourcehut/service.nix
+++ b/nixos/modules/services/misc/sourcehut/service.nix
@@ -313,7 +313,8 @@ in
             if test ! -e ${stateDir}/db; then
               # Setup the initial database.
               # Note that it stamps the alembic head afterward
-              ${cfg.python}/bin/${srvsrht}-initdb
+              ${postgresql.package}/bin/psql '${cfg.settings."${srv}.sr.ht".connection-string}' \
+                -f ${pkgs.sourcehut."${srvsrht}"}/share/sql/${srv}-schema.sql
               echo ${version} >${stateDir}/db
             fi
 
