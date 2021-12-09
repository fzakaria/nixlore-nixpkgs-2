From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb: fix on staging-next
Date: Thu, 09 Dec 2021 02:17:30 +0000
Message-ID: <149765.patch.81c7d4e36ec6@nixpkgs.nixlore.dev>
In-Reply-To: <149765@nixpkgs.nixlore.dev>
References: <149765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149765/commits/81c7d4e36ec681255dfedefcb53c1863ee08cdc2
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
