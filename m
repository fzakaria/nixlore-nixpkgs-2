From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/mysql: bind to localhost by default
Date: Wed, 16 Feb 2022 10:36:31 +0000
Message-ID: <160310.patch.4a94188ca93a@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310/commits/4a94188ca93af16eaa44283f4e65ccd2941ffcce
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hardens default configuration and brings it closer to PostgreSQL,
where default is also to bind to localhost.
---
 nixos/modules/services/databases/mysql.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 8b591108f4be..9768d5a17f4e 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -305,6 +305,7 @@ in
       {
         datadir = cfg.dataDir;
         port = mkDefault 3306;
+        bind-address = mkDefault "localhost";
       }
       (mkIf (cfg.replication.role == "master" || cfg.replication.role == "slave") {
         log-bin = "mysql-bin-${toString cfg.replication.serverId}";
