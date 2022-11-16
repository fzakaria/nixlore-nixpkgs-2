From: "psondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: divided into lts package and stable
Date: Wed, 16 Nov 2022 13:31:33 +0000
Message-ID: <201487.patch.0e0f4618cdb1@nixpkgs.nixlore.dev>
In-Reply-To: <201487@nixpkgs.nixlore.dev>
References: <201487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201487/commits/0e0f4618cdb1596e73b6612fa9d482b8738fa555
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/clickhouse/default.nix | 123 ++++++++++++++++------------
 pkgs/top-level/all-packages.nix     |   6 +-
 2 files changed, 72 insertions(+), 57 deletions(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index b797951e4112..5713c8e8e43c 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -6,71 +6,86 @@
 , nixosTests
 }:
 
-stdenv.mkDerivation rec {
-  pname = "clickhouse";
-  version = "22.8.5.29";
+let
+  common = {version-type, version, hash}: stdenv.mkDerivation {
+    pname = "clickhouse-${version-type}";
+    inherit version;
 
-  broken = stdenv.buildPlatform.is32bit; # not supposed to work on 32-bit https://github.com/ClickHouse/ClickHouse/pull/23959#issuecomment-835343685
+    broken = stdenv.buildPlatform.is32bit; # not supposed to work on 32-bit https://github.com/ClickHouse/ClickHouse/pull/23959#issuecomment-835343685
 
-  src = fetchFromGitHub {
-    owner  = "ClickHouse";
-    repo   = "ClickHouse";
-    rev    = "v${version}-lts";
-    fetchSubmodules = true;
-    sha256 = "sha256-JRdZb5YgaumTnjJEYIXh9o3NSv67DAdl9gizVKvGTJI=";
-  };
+    src = fetchFromGitHub {
+      owner  = "ClickHouse";
+      repo   = "ClickHouse";
+      rev    = "v${version}-${version-type}";
+      fetchSubmodules = true;
+      inherit hash;
+    };
 
-  nativeBuildInputs = [ cmake libtool llvm-bintools ninja ];
-  buildInputs = [
-    boost brotli capnproto cctz clang-unwrapped double-conversion
-    icu jemalloc libxml2 lld llvm lz4 libmysqlclient openssl perl
-    poco protobuf python3 rapidjson re2 rdkafka readline sparsehash unixODBC
-    xxHash zstd
-  ] ++ lib.optional stdenv.hostPlatform.isx86 libcpuid;
+    nativeBuildInputs = [ cmake libtool llvm-bintools ninja ];
+    buildInputs = [
+      boost brotli capnproto cctz clang-unwrapped double-conversion
+      icu jemalloc libxml2 lld llvm lz4 libmysqlclient openssl perl
+      poco protobuf python3 rapidjson re2 rdkafka readline sparsehash unixODBC
+      xxHash zstd
+    ] ++ lib.optional stdenv.hostPlatform.isx86 libcpuid;
 
-  postPatch = ''
-    patchShebangs src/
+    postPatch = ''
+      patchShebangs src/
+      patchShebangs cmake/ld.lld.in
 
-    substituteInPlace src/Storages/System/StorageSystemLicenses.sh \
-      --replace 'git rev-parse --show-toplevel' '$src'
-    substituteInPlace utils/check-style/check-duplicate-includes.sh \
-      --replace 'git rev-parse --show-toplevel' '$src'
-    substituteInPlace utils/check-style/check-ungrouped-includes.sh \
-      --replace 'git rev-parse --show-toplevel' '$src'
-    substituteInPlace utils/list-licenses/list-licenses.sh \
-      --replace 'git rev-parse --show-toplevel' '$src'
-    substituteInPlace utils/check-style/check-style \
-      --replace 'git rev-parse --show-toplevel' '$src'
-  '';
+      substituteInPlace src/Storages/System/StorageSystemLicenses.sh \
+        --replace 'git rev-parse --show-toplevel' '$src'
+      substituteInPlace utils/check-style/check-duplicate-includes.sh \
+        --replace 'git rev-parse --show-toplevel' '$src'
+      substituteInPlace utils/check-style/check-ungrouped-includes.sh \
+        --replace 'git rev-parse --show-toplevel' '$src'
+      substituteInPlace utils/list-licenses/list-licenses.sh \
+        --replace 'git rev-parse --show-toplevel' '$src'
+      substituteInPlace utils/check-style/check-style \
+        --replace 'git rev-parse --show-toplevel' '$src'
+    '';
 
-  cmakeFlags = [
-    "-DENABLE_TESTS=OFF"
-    "-DENABLE_CCACHE=0"
-    "-DENABLE_EMBEDDED_COMPILER=ON"
-    "-USE_INTERNAL_LLVM_LIBRARY=OFF"
-  ];
+    cmakeFlags = [
+      "-DENABLE_TESTS=OFF"
+      "-DENABLE_CCACHE=0"
+      "-DENABLE_EMBEDDED_COMPILER=ON"
+      "-USE_INTERNAL_LLVM_LIBRARY=OFF"
+    ];
 
-  postInstall = ''
-    rm -rf $out/share/clickhouse-test
+    postInstall = ''
+      rm -rf $out/share/clickhouse-test
 
-    sed -i -e '\!<log>/var/log/clickhouse-server/clickhouse-server\.log</log>!d' \
-      $out/etc/clickhouse-server/config.xml
-    substituteInPlace $out/etc/clickhouse-server/config.xml \
-      --replace "<errorlog>/var/log/clickhouse-server/clickhouse-server.err.log</errorlog>" "<console>1</console>"
-  '';
+      sed -i -e '\!<log>/var/log/clickhouse-server/clickhouse-server\.log</log>!d' \
+        $out/etc/clickhouse-server/config.xml
+      substituteInPlace $out/etc/clickhouse-server/config.xml \
+        --replace "<errorlog>/var/log/clickhouse-server/clickhouse-server.err.log</errorlog>" "<console>1</console>"
+    '';
 
-  hardeningDisable = [ "format" ];
+    hardeningDisable = [ "format" ];
 
-  # Builds in 7+h with 2 cores, and ~20m with a big-parallel builder.
-  requiredSystemFeatures = [ "big-parallel" ];
+    # Builds in 7+h with 2 cores, and ~20m with a big-parallel builder.
+    requiredSystemFeatures = [ "big-parallel" ];
 
-  passthru.tests.clickhouse = nixosTests.clickhouse;
+    passthru.tests.clickhouse = nixosTests.clickhouse;
 
-  meta = with lib; {
-    homepage = "https://clickhouse.com";
-    description = "Column-oriented database management system";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
+    meta = with lib; {
+      homepage = "https://clickhouse.com";
+      description = "Column-oriented database management system";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ orivej ];
+      platforms = platforms.linux;
+    };
+  };
+in
+{
+  clickhouse = common {
+    version-type = "stable";
+    version = "22.10.2.11";
+    hash = "sha256-jUS5EMrr5NPQld4I8d10AlIhQFaNLi6Q+VczDAd7P2U=";
+  };
+  clickhouse-lts = common {
+    version-type = "lts";
+    version = "22.8.8.3";
+    hash = "sha256-vX4Yll0zd/6yXO5NImJzuY91zPTcljSHh4+pz05phqQ=";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4061b3525f9..4e271665d368 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23520,12 +23520,12 @@ with pkgs;
 
   clamsmtp = callPackage ../servers/mail/clamsmtp { };
 
-  clickhouse = callPackage ../servers/clickhouse {
-    # upstream requires llvm12 as of v22.3.2.2
+  inherit (callPackage ../servers/clickhouse {
+    # upstream requires llvm13 as of v22.8.5.29
     inherit (llvmPackages_13) clang-unwrapped lld llvm;
     llvm-bintools = llvmPackages_13.bintools;
     stdenv = llvmPackages_13.stdenv;
-  };
+  }) clickhouse clickhouse-lts;
 
   clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
 
