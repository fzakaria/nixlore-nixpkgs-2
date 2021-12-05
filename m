From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb: fix build
Date: Sun, 05 Dec 2021 10:27:33 +0000
Message-ID: <148691.patch.1775a4fa464d@nixpkgs.nixlore.dev>
In-Reply-To: <148691@nixpkgs.nixlore.dev>
References: <148691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148691/commits/1775a4fa464d892f0ec1c99b7376d545cc177c74
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'storage/mroonga/version' file was renamed upstream in mariadb 10.6.4,
so we no longer need to rename it ourselves.

https://github.com/MariaDB/server/commit/65e3d0853860d4991430b49949d01d60b8dc97f1
---
 pkgs/servers/sql/mariadb/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 7501dab6a1bb..e6d26808eebd 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -51,8 +51,6 @@ common = rec { # attributes common to both builds
     # project dirs and that means files with version numbers get included as if
     # they were a header. This includes files name `VERSION` on
     # case-insensitive file systems.
-    sed -i 's,/version\>,/version_full,' storage/mroonga/CMakeLists.txt
-    mv storage/mroonga/version storage/mroonga/version_full
     sed -i 's,/VERSION\>,/VERSION_FULL,' cmake/mysql_version.cmake
     mv VERSION VERSION_FULL
   '';
