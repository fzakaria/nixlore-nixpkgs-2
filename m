From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] mariadb: Drop stale LLVM 11 fix
Date: Fri, 03 Dec 2021 08:16:18 +0000
Message-ID: <148396.patch.62572ee90976@nixpkgs.nixlore.dev>
In-Reply-To: <148396@nixpkgs.nixlore.dev>
References: <148396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148396/commits/62572ee90976a39f148b0b23c6bd5b99925f2103
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has updated to no longer need the changes messing with the
`version` file.
---
 pkgs/servers/sql/mariadb/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 7501dab6a1bb..82fdc2a3a38b 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -47,14 +47,6 @@ common = rec { # attributes common to both builds
 
   prePatch = ''
     sed -i 's,[^"]*/var/log,/var/log,g' storage/mroonga/vendor/groonga/CMakeLists.txt
-    # libc++abi 11 uses `#include <version>`, include paths often include
-    # project dirs and that means files with version numbers get included as if
-    # they were a header. This includes files name `VERSION` on
-    # case-insensitive file systems.
-    sed -i 's,/version\>,/version_full,' storage/mroonga/CMakeLists.txt
-    mv storage/mroonga/version storage/mroonga/version_full
-    sed -i 's,/VERSION\>,/VERSION_FULL,' cmake/mysql_version.cmake
-    mv VERSION VERSION_FULL
   '';
 
   patches = [
