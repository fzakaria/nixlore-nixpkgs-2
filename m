From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/automysqlbackup: fix after mariadb 10.6 upgrade
Date: Fri, 06 Aug 2021 16:31:18 +0000
Message-ID: <132916.patch.e728a35bfbb1@nixpkgs.nixlore.dev>
In-Reply-To: <132916@nixpkgs.nixlore.dev>
References: <132916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132916/commits/e728a35bfbb16a05d538f5830a6d3007e3267405
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

client tries to connect over TCP, which failes because this uses socket auth
---
 nixos/modules/services/backup/automysqlbackup.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/automysqlbackup.nix b/nixos/modules/services/backup/automysqlbackup.nix
index e3a8d1f79934..4fcaf9eb9301 100644
--- a/nixos/modules/services/backup/automysqlbackup.nix
+++ b/nixos/modules/services/backup/automysqlbackup.nix
@@ -73,6 +73,7 @@ in
     services.automysqlbackup.config = mapAttrs (name: mkDefault) {
       mysql_dump_username = user;
       mysql_dump_host = "localhost";
+      mysql_dump_socket = "/run/mysqld/mysqld.sock";
       backup_dir = "/var/backup/mysql";
       db_exclude = [ "information_schema" "performance_schema" ];
       mailcontent = "stdout";
