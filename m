From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] percona-xtrabackup: 8.0.13 -> 8.0.26-18
Date: Thu, 04 Nov 2021 04:51:48 +0000
Message-ID: <144578.patch.cd68793c132c@nixpkgs.nixlore.dev>
In-Reply-To: <144578@nixpkgs.nixlore.dev>
References: <144578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144578/commits/cd68793c132cd1292e58ecb14b8bcbbf962cfa02
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/percona-xtrabackup/8_0.nix     |  8 +++++---
 pkgs/tools/backup/percona-xtrabackup/generic.nix | 10 +++++++++-
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/backup/percona-xtrabackup/8_0.nix b/pkgs/tools/backup/percona-xtrabackup/8_0.nix
index 2878e93fe70c..5158ff503a8b 100644
--- a/pkgs/tools/backup/percona-xtrabackup/8_0.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/8_0.nix
@@ -1,8 +1,10 @@
-{ callPackage, ... } @ args:
+{ callPackage, boost173, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  version = "8.0.13";
-  sha256 = "0cj0fnjimv22ykfl0yk6w29wcjvqp8y8j2g1c6gcml65qazrswyr";
+  version = "8.0.26-18";
+  sha256 = "sha256-wluNdX++SP07BPei2rxWS6ATIxc+W4TZLY4TkXtg57c=";
+
+  boost = boost173;
 
   extraPatches = [
     ./../../../servers/sql/mysql/abi-check.patch
diff --git a/pkgs/tools/backup/percona-xtrabackup/generic.nix b/pkgs/tools/backup/percona-xtrabackup/generic.nix
index 7976b666bcdf..7d3f8626d3ec 100644
--- a/pkgs/tools/backup/percona-xtrabackup/generic.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/generic.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  nativeBuildInputs = [ bison boost cmake makeWrapper pkg-config ];
+  nativeBuildInputs = [ bison boost cmake makeWrapper pkg-config libevent ];
 
   buildInputs = [
     curl cyrus_sasl libaio libedit libev libevent libgcrypt libgpg-error lz4
@@ -25,9 +25,14 @@ stdenv.mkDerivation rec {
 
   patches = extraPatches;
 
+  preBuild = ''
+    export LD_LIBRARY_PATH=$(pwd)/library_output_directory
+  '';
+
   cmakeFlags = [
     "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
     "-DBUILD_CONFIG=xtrabackup_release"
+    "-DGCRYPT_LIB_PATH=${libgcrypt}/lib:${libgpg-error}/lib"
     "-DINSTALL_MYSQLTESTDIR=OFF"
     "-DWITH_BOOST=system"
     "-DWITH_CURL=system"
@@ -40,10 +45,13 @@ stdenv.mkDerivation rec {
     "-DWITH_ZLIB=system"
     "-DWITH_VALGRIND=ON"
     "-DWITH_MAN_PAGES=OFF"
+    "-DLIBEVENT_INCLUDE_PATH=${libevent.dev}/include"
+    "-DLIBEVENT_LIB_PATHS=${libevent.out}/lib"
     "-DCMAKE_SKIP_BUILD_RPATH=OFF" # To run libmysql/libmysql_api_test during build.
   ];
 
   postInstall = ''
+    chmod g-w $out
     wrapProgram "$out"/bin/xtrabackup --prefix PERL5LIB : $PERL5LIB
     rm -r "$out"/lib/plugin/debug
   '' + extraPostInstall;
