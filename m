From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libprotobuf-mutator: init at 1.0
Date: Tue, 03 Aug 2021 03:26:00 +0000
Message-ID: <132488.patch.c9d1f31f05c5@nixpkgs.nixlore.dev>
In-Reply-To: <132488@nixpkgs.nixlore.dev>
References: <132488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132488/commits/c9d1f31f05c52eb73ebac357762e2a53f87eac57
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libprotobuf-mutator/default.nix | 70 +++++++++++++++++++
 .../local_googletest.patch                    | 14 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/libraries/libprotobuf-mutator/default.nix
 create mode 100644 pkgs/development/libraries/libprotobuf-mutator/local_googletest.patch

diff --git a/pkgs/development/libraries/libprotobuf-mutator/default.nix b/pkgs/development/libraries/libprotobuf-mutator/default.nix
new file mode 100644
index 000000000000..0c8b0d868a6d
--- /dev/null
+++ b/pkgs/development/libraries/libprotobuf-mutator/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, clangStdenv
+, cmake
+, fetchFromGitHub
+, git
+, libtool
+, lzma
+, ninja
+, pkg-config
+, protobuf
+, zlib
+}:
+
+let
+  # See `src/cmake/external/googletest.cmake`.
+  googletest_src = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "release-1.11.0";
+    sha256 = "sha256-SjlJxushfry13RGA7BCjYC9oZqV4z6x8dOiHfl/wpF0=";
+  };
+in
+clangStdenv.mkDerivation rec {
+  pname = "libprotobuf-mutator";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-E4EL0c/v1IAZ7nDQQFRflls5BG5juUfq0ztTBuAGDXk=";
+  };
+
+  patches = [ ./local_googletest.patch ];
+
+  postPatch = ''
+    # Remove examples as they require to pull external repositories.
+    rm -R examples/
+    sed -e 's/add_subdirectory(examples EXCLUDE_FROM_ALL)//' -i CMakeLists.txt
+
+    # Pulls an external git repository; Unused except in examples.
+    rm cmake/external/expat.cmake
+
+    cp -R ${googletest_src}/ googletest/
+    chmod -R +w googletest
+  '';
+
+  nativeBuildInputs = [ cmake ninja pkg-config ];
+
+  buildInputs = [ libtool lzma protobuf zlib ];
+
+  cmakeFlags = [
+    "-GNinja"
+    "-DCMAKE_C_COMPILER=clang"
+    "-DCMAKE_CXX_COMPILER=clang++"
+    "-DCMAKE_BUILD_TYPE=Debug"
+    "-DPKG_CONFIG_PATH=share/pkgconfig"
+  ];
+
+  checkPhase = ''
+    ninja check
+  '';
+
+  meta = with lib; {
+    description = "A library to randomly mutate protobuffers";
+    homepage = "https://github.com/google/libprotobuf-mutator";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ pamplemousse ];
+  };
+}
diff --git a/pkgs/development/libraries/libprotobuf-mutator/local_googletest.patch b/pkgs/development/libraries/libprotobuf-mutator/local_googletest.patch
new file mode 100644
index 000000000000..324136147b30
--- /dev/null
+++ b/pkgs/development/libraries/libprotobuf-mutator/local_googletest.patch
@@ -0,0 +1,14 @@
+diff --git a/cmake/external/googletest.cmake b/cmake/external/googletest.cmake
+index 825ff9a..4ee459e 100644
+--- a/cmake/external/googletest.cmake
++++ b/cmake/external/googletest.cmake
+@@ -43,8 +43,7 @@ endforeach(lib)
+ include (ExternalProject)
+ ExternalProject_Add(${GTEST_TARGET}
+     PREFIX ${GTEST_TARGET}
+-    GIT_REPOSITORY https://github.com/google/googletest.git
+-    GIT_TAG 3f05f651ae3621db58468153e32016bc1397800b
++    SOURCE_DIR ../googletest
+     UPDATE_COMMAND ""
+     CMAKE_CACHE_ARGS -DCMAKE_C_COMPILER:FILEPATH=${CMAKE_C_COMPILER}
+                      -DCMAKE_CXX_COMPILER:FILEPATH=${CMAKE_CXX_COMPILER}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44319d78c812..3e763193678d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13843,6 +13843,8 @@ in
 
   lenmus = callPackage ../applications/misc/lenmus { };
 
+  libprotobuf-mutator = callPackage ../development/libraries/libprotobuf-mutator { };
+
   libtool = libtool_2;
 
   libtool_1_5 = callPackage ../development/tools/misc/libtool { };
