From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: 16.2.10 -> 17.2.5
Date: Fri, 16 Dec 2022 13:03:36 +0000
Message-ID: <206396.patch.3a8c9865f16c@nixpkgs.nixlore.dev>
In-Reply-To: <206396@nixpkgs.nixlore.dev>
References: <206396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206396/commits/3a8c9865f16c447736568b9351ab552ddd5c1386
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ceph/0000-fix-SPDK-build-env.patch        | 11 --------
 pkgs/tools/filesystems/ceph/default.nix       | 28 ++++++++++++-------
 2 files changed, 18 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/tools/filesystems/ceph/0000-fix-SPDK-build-env.patch

diff --git a/pkgs/tools/filesystems/ceph/0000-fix-SPDK-build-env.patch b/pkgs/tools/filesystems/ceph/0000-fix-SPDK-build-env.patch
deleted file mode 100644
index a117408b000f..000000000000
--- a/pkgs/tools/filesystems/ceph/0000-fix-SPDK-build-env.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/cmake/modules/BuildSPDK.cmake
-+++ b/cmake/modules/BuildSPDK.cmake
-@@ -35,7 +35,7 @@ macro(build_spdk)
-     # unset $CFLAGS, otherwise it will interfere with how SPDK sets
-     # its include directory.
-     # unset $LDFLAGS, otherwise SPDK will fail to mock some functions.
--    BUILD_COMMAND env -i PATH=$ENV{PATH} CC=${CMAKE_C_COMPILER} ${make_cmd} EXTRA_CFLAGS="${spdk_CFLAGS}"
-+    BUILD_COMMAND env -i PATH=$ENV{PATH} CC=${CMAKE_C_COMPILER} ${make_cmd} EXTRA_CFLAGS="${spdk_CFLAGS}" C_OPT="-mssse3"
-     BUILD_IN_SOURCE 1
-     INSTALL_COMMAND "true")
-   unset(make_cmd)
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index e2677957e9cd..3caae70e704d 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -9,7 +9,7 @@
 , gtest
 , cunit, snappy
 , makeWrapper
-, leveldb, oath-toolkit
+, oath-toolkit
 , libnl, libcap_ng
 , rdkafka
 , nixosTests
@@ -22,9 +22,12 @@
 , graphviz
 , fmt
 , python39
+, arrow-cpp
+, rocksdb
+, zstd
 
 # Optional Dependencies
-, yasm ? null, fcgi ? null, expat ? null
+, yasm ? null, expat ? null
 , curl ? null, fuse ? null
 , libedit ? null, libatomic_ops ? null
 , libs3 ? null
@@ -49,7 +52,6 @@ let
   shouldUsePkg = pkg: if pkg != null && pkg.meta.available then pkg else null;
 
   optYasm = shouldUsePkg yasm;
-  optFcgi = shouldUsePkg fcgi;
   optExpat = shouldUsePkg expat;
   optCurl = shouldUsePkg curl;
   optFuse = shouldUsePkg fuse;
@@ -68,7 +70,7 @@ let
   optLibxfs = shouldUsePkg libxfs;
   optZfs = shouldUsePkg zfs;
 
-  hasRadosgw = optFcgi != null && optExpat != null && optCurl != null && optLibedit != null;
+  hasRadosgw = optExpat != null && optCurl != null && optLibedit != null;
 
 
   # Malloc implementation (can be jemalloc, tcmalloc or null)
@@ -140,10 +142,10 @@ let
   ]);
   sitePackages = ceph-python-env.python.sitePackages;
 
-  version = "16.2.10";
+  version = "17.2.5";
   src = fetchurl {
     url = "http://download.ceph.com/tarballs/ceph-${version}.tar.gz";
-    sha256 = "sha256-342+nUV3mCX7QJfZSnKEfnQFCJwJmVQeYnefJwW/AtU=";
+    sha256 = "sha256-NiJpwUeROvh0siSaRoRrDm+C0s61CvRiIrbd7JmRspo=";
   };
 in rec {
   ceph = stdenv.mkDerivation {
@@ -151,7 +153,10 @@ in rec {
     inherit src version;
 
     patches = [
-      ./0000-fix-SPDK-build-env.patch
+      (fetchpatch {
+        url = "https://github.com/ceph/ceph/commit/144e629e33722c911c37fe58c84d90b632b1250e.patch";
+        hash = "sha256-w/PflHrXcazlEWnuxffDTJgSn2RzKtiqnoq2BZh2QcA=";
+      })
       # pacific: include/buffer: include <memory>
       # fixes build with gcc 12
       # https://github.com/ceph/ceph/pull/47295
@@ -184,14 +189,15 @@ in rec {
     buildInputs = cryptoLibsMap.${cryptoStr} ++ [
       boost ceph-python-env libxml2 optYasm optLibatomic_ops optLibs3
       malloc zlib openldap lttng-ust babeltrace gperf gtest cunit
-      snappy lz4 oath-toolkit leveldb libnl libcap_ng rdkafka
+      snappy lz4 oath-toolkit libnl libcap_ng rdkafka
       cryptsetup sqlite lua icu bzip2
+      arrow-cpp rocksdb zstd
     ] ++ lib.optionals stdenv.isLinux [
       linuxHeaders util-linux libuuid udev keyutils liburing optLibaio optLibxfs optZfs
       # ceph 14
       rdma-core rabbitmq-c
     ] ++ lib.optionals hasRadosgw [
-      optFcgi optExpat optCurl optFuse optLibedit
+      optExpat optCurl optFuse optLibedit
     ];
 
     pythonPath = [ ceph-python-env "${placeholder "out"}/${ceph-python-env.sitePackages}" ];
@@ -208,9 +214,11 @@ in rec {
     '';
 
     cmakeFlags = [
-      "-DWITH_SYSTEM_ROCKSDB=OFF"  # breaks Bluestore
       "-DCMAKE_INSTALL_DATADIR=${placeholder "lib"}/lib"
 
+      "-DWITH_SYSTEM_ARROW=ON"
+      "-DWITH_SYSTEM_ROCKSDB=ON"
+      "-DWITH_SYSTEM_ZSTD=ON"
       "-DWITH_SYSTEM_BOOST=ON"
       "-DWITH_SYSTEM_GTEST=ON"
       "-DMGR_PYTHON_VERSION=${ceph-python-env.python.pythonVersion}"
