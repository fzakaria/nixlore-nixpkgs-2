From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add old mysql-5.6 version so that slicer binary distribution can be started
Date: Sat, 15 Aug 2020 17:29:46 +0000
Message-ID: <95514.patch.b39659fa5802@nixpkgs.nixlore.dev>
In-Reply-To: <95514@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514/commits/b39659fa5802b173e48e3937bbd364215d6d4f53
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mysql/5.6.x.nix | 50 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  4 +++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/servers/sql/mysql/5.6.x.nix

diff --git a/pkgs/servers/sql/mysql/5.6.x.nix b/pkgs/servers/sql/mysql/5.6.x.nix
new file mode 100644
index 000000000000..22679a50cc4f
--- /dev/null
+++ b/pkgs/servers/sql/mysql/5.6.x.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchurl, cmake, bison, ncurses, openssl, readline, zlib, perl }:
+
+# mysql 5.6 is pretty old 3d slicer binary depends on it.
+# Maybe renaming .so libraries would do it as well.
+# I haven't checked binary compatibility
+# Note: zlib is not required; MySQL can use an internal zlib.
+
+let x = stdenv.mkDerivation rec {
+  name = "mysql-${version}";
+  version = "5.6.48";
+
+  src = fetchurl {
+    url = https://cdn.mysql.com//Downloads/MySQL-5.6/mysql-5.6.48.tar.gz;
+    sha256 = "1hima34vnq92pdrhrm9acranplq0vjvahf3wg3siyk7ps6n27942";
+  };
+
+  preConfigure = stdenv.lib.optional stdenv.isDarwin ''
+    ln -s /bin/ps $TMPDIR/ps
+    export PATH=$PATH:$TMPDIR
+  '';
+
+  buildInputs = [ cmake bison ncurses openssl readline zlib perl ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = "-DWITH_SSL=yes -DWITH_READLINE=yes -DWITH_EMBEDDED_SERVER=yes -DWITH_ZLIB=yes -DINSTALL_SCRIPTDIR=bin -DHAVE_IPV6=yes";
+
+  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
+
+  prePatch = ''
+    sed -i -e "s|/usr/bin/libtool|libtool|" cmake/libutils.cmake
+  '';
+  postInstall = ''
+    sed -i -e "s|basedir=\"\"|basedir=\"$out\"|" $out/bin/mysql_install_db
+    rm -rf $out/mysql-test $out/sql-bench
+  '';
+
+  passthru.mysqlVersion = "5.6";
+  passthru.mysqld_path = "bin";
+
+  passthru.mysql_initialize_datadir_cmd = {mysql, user, dataDir, ...}: ''
+    ${mysql}/bin/mysql_install_db "--user=${user} --datadir=${dataDir} --basedir=${mysql} ";
+  '';
+
+  meta = {
+    homepage = http://www.mysql.com/;
+    description = "The world's most popular open source database"; };
+};
+
+in x // { lib = x; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be744c37843c..2610816fb631 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16468,6 +16468,10 @@ in
 
   influxdb = callPackage ../servers/nosql/influxdb { };
 
+  mysql56 = callPackage ../servers/sql/mysql/5.6.x.nix {
+    stdenv = overrideCC stdenv gcc6;
+  };
+
   mysql57 = callPackage ../servers/sql/mysql/5.7.x.nix {
     inherit (darwin) cctools developer_cmds;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
