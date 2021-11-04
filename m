From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] percona-server80: init at 8.0.22-13
Date: Thu, 04 Nov 2021 04:51:46 +0000
Message-ID: <144578.patch.76146f3388e3@nixpkgs.nixlore.dev>
In-Reply-To: <144578@nixpkgs.nixlore.dev>
References: <144578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144578/commits/76146f3388e323a3587dcace70e1c04e43242701
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/percona/8.0.nix | 97 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  1 +
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/servers/sql/percona/8.0.nix

diff --git a/pkgs/servers/sql/percona/8.0.nix b/pkgs/servers/sql/percona/8.0.nix
new file mode 100644
index 000000000000..3d2ac378ff49
--- /dev/null
+++ b/pkgs/servers/sql/percona/8.0.nix
@@ -0,0 +1,97 @@
+{ lib, stdenv, fetchurl, fetchFromGitHub, cmake, pkg-config, ncurses, zlib, xz
+, lzo, lz4, bzip2, snappy
+, libiconv, openssl, pcre, boost, judy, bison, libxml2
+, libaio, jemalloc, cracklib, systemd, numactl
+, asio, buildEnv, check, scons, curl, perl, openldap, libtirpc, rpcsvc-proto
+}:
+
+stdenv.mkDerivation rec {
+  pname = "percona";
+  version = "8.0.22-13";
+
+  src = fetchurl {
+    url = "https://www.percona.com/downloads/Percona-Server-8.0/Percona-Server-${version}/source/tarball/percona-server-${version}.tar.gz";
+    sha256 = "16ncjy3hwzm10hi6c3smk275pv775d4j1nrgyamjrs4hfzf4jhk1";
+  };
+
+  preConfigure = lib.optional stdenv.isDarwin ''
+    ln -s /bin/ps $TMPDIR/ps
+    export PATH=$PATH:$TMPDIR
+  '';
+
+  nativeBuildInputs = [ bison cmake pkg-config ]
+    ++ lib.optionals (!stdenv.isDarwin) [ rpcsvc-proto ];
+
+  buildInputs = [
+    ncurses openssl zlib pcre jemalloc libiconv libaio systemd boost
+    curl perl openldap.dev libtirpc
+  ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+
+    "-DBUILD_CONFIG=mysql_release"
+    "-DDEFAULT_CHARSET=utf8mb4"
+    "-DDEFAULT_COLLATION=utf8mb4_unicode_ci"
+
+    "-DWITH_ZLIB=system"
+    "-DWITH_SSL=system"
+    "-DWITH_EDITLINE=bundled"
+
+    # https://www.percona.com/blog/2013/03/08/mysql-performance-impact-of-memory-allocators-part-2/
+    "-DWITH_JEMALLOC=1"
+    "-DWITH_SYSTEMD=1"
+
+    "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
+    "-DMYSQL_DATADIR=/var/lib/mysql"
+    "-DINSTALL_INFODIR=share/mysql/docs"
+    "-DINSTALL_MANDIR=share/man"
+    "-DINSTALL_PLUGINDIR=lib/mysql/plugin"
+    "-DINSTALL_INCLUDEDIR=include/mysql"
+    "-DINSTALL_DOCREADMEDIR=share/mysql"
+    "-DINSTALL_SUPPORTFILESDIR=share/mysql"
+    "-DINSTALL_MYSQLSHAREDIR=share/mysql"
+    "-DINSTALL_DOCDIR=share/mysql/docs"
+    "-DINSTALL_SHAREDIR=share/mysql"
+
+    "-DENABLED_LOCAL_INFILE=ON"
+    "-DWITH_ARCHIVE_STORAGE_ENGINE=1"
+    "-DWITH_BLACKHOLE_STORAGE_ENGINE=1"
+    "-DWITH_INNOBASE_STORAGE_ENGINE=1"
+    "-DWITHOUT_EXAMPLE_STORAGE_ENGINE=1"
+  ];
+
+  NIX_LDFLAGS = lib.optionalString stdenv.isLinux "-lgcc_s";
+  CXXFLAGS = lib.optionalString stdenv.isi686 "-fpermissive";
+
+  prePatch = ''
+    sed -i -e "s|/usr/bin/libtool|libtool|" cmake/libutils.cmake
+    patchShebangs .
+    sed -i "s|COMMAND env -i |COMMAND env -i PATH=$PATH |" \
+      storage/rocksdb/CMakeLists.txt
+
+    # Disable ABI check. See case #108154
+    sed -i "s/SET(RUN_ABI_CHECK 1)/SET(RUN_ABI_CHECK 0)/" cmake/abi_check.cmake
+
+  '';
+
+  preBuild = ''
+    export LD_LIBRARY_PATH=$(pwd)/library_output_directory
+  '';
+
+  postInstall = ''
+    rm -r $out/mysql-test
+    chmod g-w $out
+  '';
+
+  passthru.mysqlVersion = "8.0";
+
+  meta = with lib; {
+    homepage = "https://www.percona.com";
+    description = "a free, fully compatible, enhanced, open source drop-in replacement for MySQL that provides superior performance, scalability and instrumentation";
+    platforms = platforms.linux;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d34e1b8e0bc0..afe6e07237e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21042,6 +21042,7 @@ with pkgs;
 
   percona-server56 = callPackage ../servers/sql/percona/5.6.x.nix { };
   percona-server57 = callPackage ../servers/sql/percona/5.7.x.nix { };
+  percona-server80 = callPackage ../servers/sql/percona/8.0.x.nix { };
   percona-server = percona-server56;
 
   riak = callPackage ../servers/nosql/riak/2.2.0.nix {
