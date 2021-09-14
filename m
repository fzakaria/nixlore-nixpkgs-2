From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arrow-cpp_4: init at 4.0.1
Date: Tue, 14 Sep 2021 00:01:35 +0000
Message-ID: <137707.patch.b72e9821bddb@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707/commits/b72e9821bddb5174301331db0b59d0b1c41df001
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrow-cpp/4.nix    |  32 ++++
 .../libraries/arrow-cpp/default.nix           | 134 +--------------
 .../libraries/arrow-cpp/generic.nix           | 157 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   7 +-
 4 files changed, 203 insertions(+), 127 deletions(-)
 create mode 100644 pkgs/development/libraries/arrow-cpp/4.nix
 create mode 100644 pkgs/development/libraries/arrow-cpp/generic.nix

diff --git a/pkgs/development/libraries/arrow-cpp/4.nix b/pkgs/development/libraries/arrow-cpp/4.nix
new file mode 100644
index 000000000000..b71967b4beb4
--- /dev/null
+++ b/pkgs/development/libraries/arrow-cpp/4.nix
@@ -0,0 +1,32 @@
+{ callPackage, fetchurl, fetchFromGitHub, ... } @ args:
+
+callPackage ./generic.nix (args // {
+  version = "4.0.1";
+  srcHash = "sha256-dcy/ona5JcaxyXipIP8vMMSw0/34tRd3kVtvaaIRiW4=";
+
+  arrow-testing = fetchFromGitHub {
+    owner = "apache";
+    repo = "arrow-testing";
+    rev = "d6c4deb22c4b4e9e3247a2f291046e3c671ad235";
+    hash = "sha256-MfiJYRYdoa1rqNGV0ab5/JhUPYooyQPuF8NUJSO2kDM=";
+  };
+
+  parquet-testing = fetchFromGitHub {
+    owner = "apache";
+    repo = "parquet-testing";
+    rev = "ddd898958803cb89b7156c6350584d1cda0fe8de";
+    hash = "sha256-gK04mj1Fuhkf82NDMrXplFa+cr/3Ij7I9VnYfinuJlg=";
+  };
+
+  arrow-jemalloc = fetchurl {
+    url =
+      "https://github.com/jemalloc/jemalloc/releases/download/5.2.1/jemalloc-5.2.1.tar.bz2";
+    hash = "sha256-NDMOXOJ2CZ4uiVDZM121qHVomkxqVnUe87HYxTf4h/Y=";
+  };
+
+  arrow-mimalloc = fetchurl {
+    url =
+      "https://github.com/microsoft/mimalloc/archive/v1.6.4.tar.gz";
+    hash = "sha256-+mFrGudrVY7DjEEcWa+lK1lj1+escFUZVeBgchLYCq0=";
+  };
+})
diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index bea566174689..2600738269cc 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -1,11 +1,9 @@
-{ stdenv, lib, fetchurl, fetchFromGitHub, fixDarwinDylibNames
-, autoconf, boost, brotli, cmake, flatbuffers, gflags, glog, gtest, lz4
-, perl, python3, rapidjson, re2, snappy, thrift, utf8proc, which, xsimd
-, zlib, zstd
-, enableShared ? !stdenv.hostPlatform.isStatic
-}:
+{ callPackage, fetchurl, fetchFromGitHub, ... } @ args:
+
+callPackage ./generic.nix (args // {
+  version = "5.0.0";
+  srcHash = "sha256-w7QxPspZTCD3Yag2cZchqvB2AAGviWuuw6tkQg/5kQo=";
 
-let
   arrow-testing = fetchFromGitHub {
     owner = "apache";
     repo = "arrow-testing";
@@ -20,18 +18,7 @@ let
     hash = "sha256-gK04mj1Fuhkf82NDMrXplFa+cr/3Ij7I9VnYfinuJlg=";
   };
 
-in stdenv.mkDerivation rec {
-  pname = "arrow-cpp";
-  version = "5.0.0";
-
-  src = fetchurl {
-    url =
-      "mirror://apache/arrow/arrow-${version}/apache-arrow-${version}.tar.gz";
-    hash = "sha256-w7QxPspZTCD3Yag2cZchqvB2AAGviWuuw6tkQg/5kQo=";
-  };
-  sourceRoot = "apache-arrow-${version}/cpp";
-
-  ARROW_JEMALLOC_URL = fetchurl {
+  arrow-jemalloc = fetchurl {
     # From
     # ./cpp/cmake_modules/ThirdpartyToolchain.cmake
     # ./cpp/thirdparty/versions.txt
@@ -40,7 +27,7 @@ in stdenv.mkDerivation rec {
     hash = "sha256-NDMOXOJ2CZ4uiVDZM121qHVomkxqVnUe87HYxTf4h/Y=";
   };
 
-  ARROW_MIMALLOC_URL = fetchurl {
+  arrow-mimalloc = fetchurl {
     # From
     # ./cpp/cmake_modules/ThirdpartyToolchain.cmake
     # ./cpp/thirdparty/versions.txt
@@ -48,109 +35,4 @@ in stdenv.mkDerivation rec {
       "https://github.com/microsoft/mimalloc/archive/v1.7.2.tar.gz";
     hash = "sha256-sZEuNUVlpLaYQQ91g8D4OTSm27Ot5Uq33csVaTIJNr0=";
   };
-
-  patches = [
-    # patch to fix python-test
-    ./darwin.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    autoconf # for vendored jemalloc
-    flatbuffers
-  ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
-  buildInputs = [
-    boost
-    brotli
-    flatbuffers
-    gflags
-    glog
-    gtest
-    lz4
-    rapidjson
-    re2
-    snappy
-    thrift
-    utf8proc
-    zlib
-    zstd
-  ] ++ lib.optionals enableShared [
-    python3.pkgs.python
-    python3.pkgs.numpy
-  ];
-
-  preConfigure = ''
-    patchShebangs build-support/
-  '';
-
-  cmakeFlags = [
-    "-DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON"
-    "-DARROW_BUILD_SHARED=${if enableShared then "ON" else "OFF"}"
-    "-DARROW_BUILD_STATIC=${if enableShared then "OFF" else "ON"}"
-    "-DARROW_BUILD_TESTS=ON"
-    "-DARROW_VERBOSE_THIRDPARTY_BUILD=ON"
-    "-DARROW_DEPENDENCY_SOURCE=SYSTEM"
-    "-DARROW_DEPENDENCY_USE_SHARED=${if enableShared then "ON" else "OFF"}"
-    "-DARROW_COMPUTE=ON"
-    "-DARROW_CSV=ON"
-    "-DARROW_DATASET=ON"
-    "-DARROW_JSON=ON"
-    "-DARROW_PLASMA=ON"
-    # Disable Python for static mode because openblas is currently broken there.
-    "-DARROW_PYTHON=${if enableShared then "ON" else "OFF"}"
-    "-DARROW_USE_GLOG=ON"
-    "-DARROW_WITH_BROTLI=ON"
-    "-DARROW_WITH_LZ4=ON"
-    "-DARROW_WITH_SNAPPY=ON"
-    "-DARROW_WITH_UTF8PROC=ON"
-    "-DARROW_WITH_ZLIB=ON"
-    "-DARROW_WITH_ZSTD=ON"
-    "-DARROW_MIMALLOC=ON"
-    # Parquet options:
-    "-DARROW_PARQUET=ON"
-    "-DPARQUET_BUILD_EXECUTABLES=ON"
-  ] ++ lib.optionals (!enableShared) [
-    "-DARROW_TEST_LINKAGE=static"
-  ] ++ lib.optionals stdenv.isDarwin [
-    "-DCMAKE_SKIP_BUILD_RPATH=OFF" # needed for tests
-    "-DCMAKE_INSTALL_RPATH=@loader_path/../lib" # needed for tools executables
-  ] ++ lib.optional (!stdenv.isx86_64) "-DARROW_USE_SIMD=OFF";
-
-  ARROW_XSIMD_URL = xsimd.src;
-
-  doInstallCheck = true;
-  ARROW_TEST_DATA =
-    if doInstallCheck then "${arrow-testing}/data" else null;
-  PARQUET_TEST_DATA =
-    if doInstallCheck then "${parquet-testing}/data" else null;
-  GTEST_FILTER =
-    if doInstallCheck then let
-      # Upstream Issue: https://issues.apache.org/jira/browse/ARROW-11398
-      filteredTests = lib.optionals stdenv.hostPlatform.isAarch64 [
-        "TestFilterKernelWithNumeric/3.CompareArrayAndFilterRandomNumeric"
-        "TestFilterKernelWithNumeric/7.CompareArrayAndFilterRandomNumeric"
-        "TestCompareKernel.PrimitiveRandomTests"
-      ];
-    in "-${builtins.concatStringsSep ":" filteredTests}" else null;
-  installCheckInputs = [ perl which ];
-  installCheckPhase =
-  let
-    excludedTests = lib.optionals stdenv.isDarwin [
-      # Some plasma tests need to be patched to use a shorter AF_UNIX socket
-      # path on Darwin. See https://github.com/NixOS/nix/pull/1085
-      "plasma-external-store-tests"
-      "plasma-client-tests"
-    ];
-  in ''
-    ctest -L unittest -V \
-      --exclude-regex '^(${builtins.concatStringsSep "|" excludedTests})$'
-  '';
-
-  meta = with lib; {
-    description = "A  cross-language development platform for in-memory data";
-    homepage = "https://arrow.apache.org/";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ tobim veprbl ];
-  };
-}
+})
diff --git a/pkgs/development/libraries/arrow-cpp/generic.nix b/pkgs/development/libraries/arrow-cpp/generic.nix
new file mode 100644
index 000000000000..8ef39049fe48
--- /dev/null
+++ b/pkgs/development/libraries/arrow-cpp/generic.nix
@@ -0,0 +1,157 @@
+{ autoconf
+, boost
+, brotli
+, cmake
+, enableShared ? !stdenv.hostPlatform.isStatic
+, fetchFromGitHub
+, fetchurl
+, fixDarwinDylibNames
+, flatbuffers
+, gflags
+, glog
+, gtest
+, lib
+, lz4
+, perl
+, python3
+, rapidjson
+, re2
+, snappy
+, stdenv
+, thrift
+, utf8proc
+, which
+, xsimd
+, zlib
+, zstd
+, arrow-testing
+, parquet-testing
+, arrow-jemalloc
+, arrow-mimalloc
+, version
+, srcHash
+, ...
+}:
+
+stdenv.mkDerivation rec {
+  inherit version;
+  pname = "arrow-cpp";
+
+  src = fetchurl {
+    url =
+      "mirror://apache/arrow/arrow-${version}/apache-arrow-${version}.tar.gz";
+    hash = srcHash;
+  };
+  sourceRoot = "apache-arrow-${version}/cpp";
+
+  ARROW_JEMALLOC_URL = arrow-jemalloc;
+  ARROW_MIMALLOC_URL = arrow-mimalloc;
+
+  patches = [
+    # patch to fix python-test
+    ./darwin.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    autoconf # for vendored jemalloc
+    flatbuffers
+  ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
+  buildInputs = [
+    boost
+    brotli
+    flatbuffers
+    gflags
+    glog
+    gtest
+    lz4
+    rapidjson
+    re2
+    snappy
+    thrift
+    utf8proc
+    zlib
+    zstd
+  ] ++ lib.optionals enableShared [
+    python3.pkgs.python
+    python3.pkgs.numpy
+  ];
+
+  preConfigure = ''
+    patchShebangs build-support/
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON"
+    "-DARROW_BUILD_SHARED=${if enableShared then "ON" else "OFF"}"
+    "-DARROW_BUILD_STATIC=${if enableShared then "OFF" else "ON"}"
+    "-DARROW_BUILD_TESTS=ON"
+    "-DARROW_VERBOSE_THIRDPARTY_BUILD=ON"
+    "-DARROW_DEPENDENCY_SOURCE=SYSTEM"
+    "-DARROW_DEPENDENCY_USE_SHARED=${if enableShared then "ON" else "OFF"}"
+    "-DARROW_COMPUTE=ON"
+    "-DARROW_CSV=ON"
+    "-DARROW_DATASET=ON"
+    "-DARROW_JSON=ON"
+    "-DARROW_PLASMA=ON"
+    # Disable Python for static mode because openblas is currently broken there.
+    "-DARROW_PYTHON=${if enableShared then "ON" else "OFF"}"
+    "-DARROW_USE_GLOG=ON"
+    "-DARROW_WITH_BROTLI=ON"
+    "-DARROW_WITH_LZ4=ON"
+    "-DARROW_WITH_SNAPPY=ON"
+    "-DARROW_WITH_UTF8PROC=ON"
+    "-DARROW_WITH_ZLIB=ON"
+    "-DARROW_WITH_ZSTD=ON"
+    "-DARROW_MIMALLOC=ON"
+    # Parquet options:
+    "-DARROW_PARQUET=ON"
+    "-DPARQUET_BUILD_EXECUTABLES=ON"
+  ] ++ lib.optionals (!enableShared) [
+    "-DARROW_TEST_LINKAGE=static"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-DCMAKE_SKIP_BUILD_RPATH=OFF" # needed for tests
+    "-DCMAKE_INSTALL_RPATH=@loader_path/../lib" # needed for tools executables
+  ] ++ lib.optional (!stdenv.isx86_64) "-DARROW_USE_SIMD=OFF";
+
+  ARROW_XSIMD_URL = xsimd.src;
+
+  doInstallCheck = true;
+  ARROW_TEST_DATA =
+    if doInstallCheck then "${arrow-testing}/data" else null;
+  PARQUET_TEST_DATA =
+    if doInstallCheck then "${parquet-testing}/data" else null;
+  GTEST_FILTER =
+    if doInstallCheck then
+      let
+        # Upstream Issue: https://issues.apache.org/jira/browse/ARROW-11398
+        filteredTests = lib.optionals stdenv.hostPlatform.isAarch64 [
+          "TestFilterKernelWithNumeric/3.CompareArrayAndFilterRandomNumeric"
+          "TestFilterKernelWithNumeric/7.CompareArrayAndFilterRandomNumeric"
+          "TestCompareKernel.PrimitiveRandomTests"
+        ];
+      in
+      "-${builtins.concatStringsSep ":" filteredTests}" else null;
+  installCheckInputs = [ perl which ];
+  installCheckPhase =
+    let
+      excludedTests = lib.optionals stdenv.isDarwin [
+        # Some plasma tests need to be patched to use a shorter AF_UNIX socket
+        # path on Darwin. See https://github.com/NixOS/nix/pull/1085
+        "plasma-external-store-tests"
+        "plasma-client-tests"
+      ];
+    in
+    ''
+      ctest -L unittest -V \
+        --exclude-regex '^(${builtins.concatStringsSep "|" excludedTests})$'
+    '';
+
+  meta = with lib; {
+    description = "A cross-language development platform for in-memory data";
+    homepage = "https://arrow.apache.org/";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ tobim veprbl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acd92efaac3e..c24698622261 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14992,10 +14992,15 @@ with pkgs;
 
   arrayfire = callPackage ../development/libraries/arrayfire {};
 
-  arrow-cpp = callPackage ../development/libraries/arrow-cpp ({
+  arrow-cpp_4 = callPackage ../development/libraries/arrow-cpp/4.nix ({
   } // lib.optionalAttrs (stdenv.hostPlatform.isi686 && stdenv.cc.isGNU) {
     stdenv = overrideCC stdenv buildPackages.gcc6; # hidden symbol `__divmoddi4'
   });
+  arrow-cpp_5 = callPackage ../development/libraries/arrow-cpp/default.nix ({
+  } // lib.optionalAttrs (stdenv.hostPlatform.isi686 && stdenv.cc.isGNU) {
+    stdenv = overrideCC stdenv buildPackages.gcc6; # hidden symbol `__divmoddi4'
+  });
+  arrow-cpp = arrow-cpp_5;
 
   assimp = callPackage ../development/libraries/assimp { };
 
