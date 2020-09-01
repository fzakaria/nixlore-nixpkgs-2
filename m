From: "mohe2015" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/mysql: Fix for databases with special characters
Date: Tue, 01 Sep 2020 14:50:58 +0000
Message-ID: <96910.patch.97ed2d3763c3@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910/commits/97ed2d3763c308eae82760f3e6dd88c78fc615ec
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index b801b5cce635..757688de98d4 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -483,7 +483,7 @@ in
             ''
               ( echo "CREATE USER IF NOT EXISTS '${user.name}'@'localhost' IDENTIFIED WITH ${if isMariaDB then "unix_socket" else "auth_socket"};"
                 ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
-                  echo "GRANT ${permission} ON ${database} TO '${user.name}'@'localhost';"
+                  echo 'GRANT ${permission} ON ${database} TO `${user.name}`@`localhost`;'
                 '') user.ensurePermissions)}
               ) | ${cfg.package}/bin/mysql -N
             '') cfg.ensureUsers}
