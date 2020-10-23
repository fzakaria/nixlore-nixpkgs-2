From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@affinitic.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix 32 bit mysql mariadb test using MyRocks
Date: Fri, 23 Oct 2020 22:08:42 +0000
Message-ID: <101504.patch.897cd77e6ea3@nixpkgs.nixlore.dev>
In-Reply-To: <101504@nixpkgs.nixlore.dev>
References: <101504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101504/commits/897cd77e6ea31d00c9e8336b1e91d65774cbd2e7
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated in [1], MyRocks requires 64 bit platform to compile

[1] https://mariadb.com/kb/en/building-myrocks-in-mariadb/
---
 nixos/tests/mysql/mysql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
index 5437a2860437..bb1efd99985b 100644
--- a/nixos/tests/mysql/mysql.nix
+++ b/nixos/tests/mysql/mysql.nix
@@ -171,7 +171,7 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
     mariadb.succeed(
         "echo 'use testdb; select test_id from tests;' | sudo -u testuser mysql -u testuser -N | grep 42"
     )
-
+  '' + pkgs.stdenv.lib.optionalString pkgs.stdenv.is64bit ''
     # Check if RocksDB plugin works
     mariadb.succeed(
         "echo 'use testdb; create table rocksdb (test_id INT, PRIMARY KEY (test_id)) ENGINE = RocksDB;' | sudo -u testuser mysql -u testuser"
