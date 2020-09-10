From: "Vladimir Che" <vl.che@ncube.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] foundationdb: add branch 6.2
Date: Thu, 10 Sep 2020 18:00:20 +0000
Message-ID: <97683.patch.afd80b43f66c@nixpkgs.nixlore.dev>
In-Reply-To: <97683@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683/commits/afd80b43f66cd39333063f7557cd43516204c54b
X-GitHub-Login: vlche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/cmake62.nix         | 130 ++++++++++++++++++
 pkgs/servers/foundationdb/default.nix         |  22 ++-
 .../patches/cmakelists-dsuffix.patch          |  28 ++++
 .../patches/cmakelists-errors-6.2.patch       |  19 +++
 pkgs/top-level/all-packages.nix               |   1 +
 pkgs/top-level/python-packages.nix            |   1 +
 6 files changed, 200 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/foundationdb/cmake62.nix
 create mode 100644 pkgs/servers/foundationdb/patches/cmakelists-dsuffix.patch
 create mode 100644 pkgs/servers/foundationdb/patches/cmakelists-errors-6.2.patch

diff --git a/pkgs/servers/foundationdb/cmake62.nix b/pkgs/servers/foundationdb/cmake62.nix
new file mode 100644
index 000000000000..ea5e6c6cdad5
--- /dev/null
+++ b/pkgs/servers/foundationdb/cmake62.nix
@@ -0,0 +1,130 @@
+# This builder is for FoundationDB CMake build system.
+
+{ lib, fetchFromGitHub
+, cmake, ninja, boost, python3, openjdk, mono, openssl
+
+, gccStdenv, llvmPackages
+, useClang ? false
+, ...
+}:
+
+let
+  stdenv = if useClang then llvmPackages.libcxxStdenv else gccStdenv;
+
+  tests = with builtins;
+    builtins.replaceStrings [ "\n" ] [ " " ] (lib.fileContents ./test-list.txt);
+
+  makeFdb =
+    { version
+    , branch # unused
+    , sha256
+    , rev ? "refs/tags/${version}"
+    , officialRelease ? true
+    , patches ? []
+    }: stdenv.mkDerivation {
+        pname = "foundationdb";
+        inherit version;
+
+        src = fetchFromGitHub {
+          owner = "apple";
+          repo  = "foundationdb";
+          inherit rev sha256;
+        };
+
+        buildInputs = [ openssl boost ];
+        nativeBuildInputs = [ cmake ninja python3 openjdk mono ]
+          ++ lib.optional useClang [ llvmPackages.lld ];
+
+        separateDebugInfo = true;
+        enableParallelBuilding = true;
+        dontFixCmake = true;
+
+        cmakeFlags =
+          [ "-DCMAKE_BUILD_TYPE=Release"
+            (lib.optionalString officialRelease "-DFDB_RELEASE=TRUE")
+
+            # FIXME: why can't openssl be found automatically?
+            "-DOPENSSL_USE_STATIC_LIBS=FALSE"
+            "-DOPENSSL_INCLUDE_DIR=${openssl.dev}"
+            "-DOPENSSL_CRYPTO_LIBRARY=${openssl.out}/lib/libcrypto.so"
+            "-DOPENSSL_SSL_LIBRARY=${openssl.out}/lib/libssl.so"
+            "-DOPENSSL_TLS_LIBRARY=${openssl.out}/lib/libtls.so"
+
+            # LTO brings up overall build time, but results in much smaller
+            # binaries for all users and the cache.
+            (lib.optionalString (!useClang) "-DUSE_LTO=ON")
+
+            # Gold helps alleviate the link time, especially when LTO is
+            # enabled. But even then, it still takes a majority of the time.
+            # Same with LLD when Clang is available.
+            (lib.optionalString useClang    "-DUSE_LD=LLD")
+            (lib.optionalString (!useClang) "-DUSE_LD=GOLD")
+          ];
+
+        inherit patches;
+
+        # fix up the use of the very weird and custom 'fdb_install' command by just
+        # replacing it with cmake's ordinary version.
+        postPatch = ''
+        for x in bindings/c/CMakeLists.txt fdbserver/CMakeLists.txt fdbmonitor/CMakeLists.txt fdbbackup/CMakeLists.txt fdbcli/CMakeLists.txt; do 
+            substituteInPlace $x --replace 'fdb_install' 'install'
+        done
+        '';
+
+        # the install phase for cmake is pretty wonky right now since it's not designed to
+        # coherently install packages as most linux distros expect -- it's designed to build
+        # packaged artifacts that are shipped in RPMs, etc. we need to add some extra code to
+        # cmake upstream to fix this, and if we do, i think most of this can go away.
+        postInstall = ''
+          mv $out/sbin/fdbserver $out/bin/fdbserver
+          rm -rf \
+            $out/lib/systemd $out/Library $out/usr $out/sbin \
+            $out/var $out/log $out/etc
+
+          mv $out/fdbmonitor/fdbmonitor $out/bin/fdbmonitor && rm -rf $out/fdbmonitor
+
+          rm -rf $out/lib/foundationdb/
+          mkdir $out/libexec && ln -sfv $out/bin/fdbbackup $out/libexec/backup_agent
+
+          mkdir $out/include/foundationdb && \
+            mv $out/include/*.h $out/include/*.options $out/include/foundationdb
+
+          # move results into multi outputs
+          mkdir -p $dev $lib
+          mv $out/include $dev/include
+          mv $out/lib $lib/lib
+
+          # python bindings
+          # NB: use the original setup.py.in, so we can substitute VERSION correctly
+          cp ../LICENSE ./bindings/python
+          substitute ../bindings/python/setup.py.in ./bindings/python/setup.py \
+            --replace 'VERSION' "${version}"
+          rm -f ./bindings/python/setup.py.* ./bindings/python/CMakeLists.txt
+          rm -f ./bindings/python/fdb/*.pth # remove useless files
+          rm -f ./bindings/python/*.rst ./bindings/python/*.mk
+
+          cp -R ./bindings/python/                          tmp-pythonsrc/
+          tar -zcf $pythonsrc --transform s/tmp-pythonsrc/python-foundationdb/ ./tmp-pythonsrc/
+
+          # java bindings
+          mkdir -p $lib/share/java
+          mv lib/fdb-java-*.jar $lib/share/java/fdb-java.jar
+
+          # include the tests
+          mkdir -p $out/share/test
+          (cd ../tests && for x in ${tests}; do
+            cp --parents $x $out/share/test
+          done)
+        '';
+
+        outputs = [ "out" "dev" "lib" "pythonsrc" ];
+
+        meta = with stdenv.lib; {
+          description = "Open source, distributed, transactional key-value store";
+          homepage    = https://www.foundationdb.org;
+          license     = licenses.asl20;
+          platforms   = [ "x86_64-linux" ];
+          maintainers = with maintainers; [ vlche ];
+       };
+    };
+in makeFdb
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 0e608051a9ea..0f617ef2d731 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -2,7 +2,7 @@
 , lib, fetchurl, fetchpatch, fetchFromGitHub
 
 , cmake, ninja, which, findutils, m4, gawk
-, python, python3, openjdk, mono, libressl, boost
+, python, python3, openjdk, mono, libressl, boost, openssl
 }@args:
 
 let
@@ -11,6 +11,10 @@ let
     gccStdenv    = gccStdenv;
     llvmPackages = llvmPackages;
   });
+  cmakeBuild62 = import ./cmake62.nix (args // {
+    gccStdenv    = gccStdenv;
+    llvmPackages = llvmPackages;
+  });
 
   python3-six-patch = fetchpatch {
     name   = "update-python-six.patch";
@@ -87,4 +91,20 @@ in with builtins; {
     ];
   };
 
+  # 6.2 and later versions should always use CMake
+  # ------------------------------------------------------
+
+  foundationdb62 = cmakeBuild62 {
+    version = "6.2.25";
+    branch  = "release-6.2";
+    sha256  = "01p8q0kpcnki65hlk5sav2isjlskqrwq5281maghhk9fzsc1cx26";
+
+    patches = [
+      ./patches/cmakelists-dsuffix.patch
+      ./patches/cmakelists-errors-6.2.patch
+      ./patches/suppress-clang-warnings.patch
+      glibc230-fix
+    ];
+  };
+
 }
diff --git a/pkgs/servers/foundationdb/patches/cmakelists-dsuffix.patch b/pkgs/servers/foundationdb/patches/cmakelists-dsuffix.patch
new file mode 100644
index 000000000000..18d875c10198
--- /dev/null
+++ b/pkgs/servers/foundationdb/patches/cmakelists-dsuffix.patch
@@ -0,0 +1,28 @@
+diff --git a/bindings/c/CMakeLists.txt b/bindings/c/CMakeLists.txt
+index 75b0a4e32..392b0ea21 100644
+--- a/bindings/c/CMakeLists.txt
++++ b/bindings/c/CMakeLists.txt
+@@ -131,13 +131,11 @@ fdb_install(
+   FILES foundationdb/fdb_c.h
+   ${CMAKE_CURRENT_BINARY_DIR}/foundationdb/fdb_c_options.g.h
+   ${CMAKE_SOURCE_DIR}/fdbclient/vexillographer/fdb.options
+-  DESTINATION include
+-  DESTINATION_SUFFIX /foundationdb
++  DESTINATION include/foundationdb
+   COMPONENT clients)
+ fdb_install(
+   FILES "${project_config}" "${version_config}"
+-  DESTINATION lib
+-  DESTINATION_SUFFIX "/cmake/${targets_export_name}"
++  DESTINATION "lib/cmake/${targets_export_name}"
+   COMPONENT clients)
+ fdb_configure_and_install(
+   FILE "${PROJECT_SOURCE_DIR}/cmake/foundationdb-client.pc.in"
+@@ -146,6 +144,5 @@ fdb_configure_and_install(
+   COMPONENT clients)
+ fdb_install(
+   EXPORT ${targets_export_name}
+-  DESTINATION lib
+-  DESTINATION_SUFFIX "/cmake/${targets_export_name}"
++  DESTINATION "lib/cmake/${targets_export_name}"
+   COMPONENT clients)
diff --git a/pkgs/servers/foundationdb/patches/cmakelists-errors-6.2.patch b/pkgs/servers/foundationdb/patches/cmakelists-errors-6.2.patch
new file mode 100644
index 000000000000..637554b8f8ad
--- /dev/null
+++ b/pkgs/servers/foundationdb/patches/cmakelists-errors-6.2.patch
@@ -0,0 +1,19 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 002c0b748..d819ca0b4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -77,11 +77,12 @@ message(STATUS "Current git version ${CURRENT_GIT_VERSION}")
+ 
+ if(NOT WIN32)
+   add_custom_target(version_file ALL DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/versions.target)
++# dirty hack for nixos to stop cmake complaining about version mismatch
+   execute_process(
+-    COMMAND ${CMAKE_CURRENT_SOURCE_DIR}/build/get_version.sh ${CMAKE_CURRENT_SOURCE_DIR}/versions.target
++    COMMAND bash "-c" "cat ${CMAKE_CURRENT_SOURCE_DIR}/versions.target| grep '<Version>' | sed -e 's,^[^>]*>,,' -e 's,<.*,,'"
+     OUTPUT_VARIABLE FDB_VERSION_WNL)
+   execute_process(
+-    COMMAND ${CMAKE_CURRENT_SOURCE_DIR}/build/get_package_name.sh ${CMAKE_CURRENT_SOURCE_DIR}/versions.target
++    COMMAND bash "-c" "cat ${CMAKE_CURRENT_SOURCE_DIR}/versions.target | grep '<PackageName>' | sed -e 's,^[^>]*>,,' -e 's,<.*,,'"
+     OUTPUT_VARIABLE FDB_PACKAGE_NAME_WNL)
+   string(STRIP "${FDB_VERSION_WNL}" FDB_VERSION_TARGET_FILE)
+   string(STRIP "${FDB_PACKAGE_NAME_WNL}" FDB_PACKAGE_NAME_TARGET_FILE)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bce07e4f5f7..9ce5f442b93b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3798,6 +3798,7 @@ in
     foundationdb52
     foundationdb60
     foundationdb61
+    foundationdb62
   ;
 
   foundationdb = foundationdb61;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ddc1375f276b..6f16af03818f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2177,6 +2177,7 @@ in {
   foundationdb52 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb52; };
   foundationdb60 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb60; };
   foundationdb61 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb61; };
+  foundationdb62 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb62; };
 
   foxdot = callPackage ../development/python-modules/foxdot { };
 
