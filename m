From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] mariadb-embedded: add override to enable building libmysqld.so
Date: Tue, 25 Oct 2022 21:03:47 +0000
Message-ID: <197794.patch.9517864e93f7@nixpkgs.nixlore.dev>
In-Reply-To: <197794@nixpkgs.nixlore.dev>
References: <197794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197794/commits/9517864e93f760e6ac56f114b73ecdcbb1db87db
X-GitHub-Login: stnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 9 +++++++--
 pkgs/top-level/all-packages.nix      | 5 +++++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 7190f1209e08..318ec6bab6e8 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -13,6 +13,7 @@
 , fmt_8
 , withStorageMroonga ? true, kytea, libsodium, msgpack, zeromq
 , withStorageRocks ? true
+, withEmbedded ? false
 }:
 
 let
@@ -103,7 +104,7 @@ commonOptions = packageSettings: rec { # attributes common to both builds
     "-DCMAKE_CROSSCOMPILING_EMULATOR=${stdenv.hostPlatform.emulator buildPackages}"
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (!withEmbedded) ''
     # Remove Development components. Need to use libmysqlclient.
     rm "$out"/lib/mysql/plugin/daemon_example.ini
     rm "$out"/lib/{libmariadb.a,libmariadbclient.a,libmysqlclient.a,libmysqlclient_r.a,libmysqlservices.a}
@@ -184,6 +185,10 @@ in stdenv.mkDerivation (common // {
     ++ lib.optionals withStorageMroonga [ kytea libsodium msgpack zeromq ]
     ++ lib.optionals (lib.versionAtLeast common.version "10.7") [ fmt_8 ];
 
+  propagatedBuildInputs = lib.optionals withEmbedded
+    (lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) pmdk.lib
+      ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch32) numactl);
+
   patches = common.patches;
 
   postPatch = ''
@@ -196,7 +201,7 @@ in stdenv.mkDerivation (common // {
     "-DENABLED_LOCAL_INFILE=OFF"
     "-DWITH_READLINE=ON"
     "-DWITH_EXTRA_CHARSETS=all"
-    "-DWITH_EMBEDDED_SERVER=OFF"
+    "-DWITH_EMBEDDED_SERVER=${if withEmbedded then "ON" else "OFF"}"
     "-DWITH_UNIT_TESTS=OFF"
     "-DWITH_WSREP=ON"
     "-DWITH_INNODB_DISALLOW_WRITES=ON"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fa7db54f210..177033902e40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23693,6 +23693,11 @@ with pkgs;
     mariadb_109
   ;
   mariadb = mariadb_106;
+  mariadb-embedded = (callPackage ../servers/sql/mariadb {
+    inherit (darwin) cctools;
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+    withEmbedded = true;
+  }).mariadb_106;
 
   mongodb = hiPrio mongodb-3_4;
 
