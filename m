From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.4.15 -> 10.5.8
Date: Fri, 20 Nov 2020 18:54:37 +0000
Message-ID: <91944.rc527908182@nixpkgs.nixlore.dev>
In-Reply-To: <91944.rc527193570@nixpkgs.nixlore.dev>
References: <91944@nixpkgs.nixlore.dev> <91944.rc527193570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91944#discussion_r527908182
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
> @@ -185,19 +185,5 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
>      mariadb.succeed(
>          "echo 'use testdb; drop table rocksdb;' | sudo -u testuser mysql -u testuser"
>      )
> -  '' + pkgs.stdenv.lib.optionalString pkgs.stdenv.isx86_64 ''

TokuDB building with this patch
```
diff --git a/storage/tokudb/CMakeLists.txt b/storage/tokudb/CMakeLists.txt
index bc7e5826..eaad6488 100644
--- a/storage/tokudb/CMakeLists.txt
+++ b/storage/tokudb/CMakeLists.txt
@@ -38,7 +38,6 @@ SET(TOKUDB_SOURCES
     tokudb_thread.cc
     tokudb_dir_cmd.cc)
 MYSQL_ADD_PLUGIN(tokudb ${TOKUDB_SOURCES} STORAGE_ENGINE MODULE_ONLY
-                 DISABLED
                  COMPONENT tokudb-engine CONFIG ${CMAKE_CURRENT_BINARY_DIR}/tokudb.cnf)

 IF(NOT TARGET tokudb)
```
Need return?
