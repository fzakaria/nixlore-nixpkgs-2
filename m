From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/54] mariadb: Add comment to clarify version file renames
Date: Wed, 09 Jun 2021 22:28:25 +0000
Message-ID: <126411.patch.b91a3f754af8@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411/commits/b91a3f754af8d4f06309f9256746216dac79bb4d
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index f183a1fb12b5..7501dab6a1bb 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -47,6 +47,10 @@ common = rec { # attributes common to both builds
 
   prePatch = ''
     sed -i 's,[^"]*/var/log,/var/log,g' storage/mroonga/vendor/groonga/CMakeLists.txt
+    # libc++abi 11 uses `#include <version>`, include paths often include
+    # project dirs and that means files with version numbers get included as if
+    # they were a header. This includes files name `VERSION` on
+    # case-insensitive file systems.
     sed -i 's,/version\>,/version_full,' storage/mroonga/CMakeLists.txt
     mv storage/mroonga/version storage/mroonga/version_full
     sed -i 's,/VERSION\>,/VERSION_FULL,' cmake/mysql_version.cmake
