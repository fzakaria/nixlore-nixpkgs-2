From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: init 3.24
Date: Thu, 01 Jun 2023 13:49:02 +0000
Message-ID: <235392.patch.4a8c1e64947e@nixpkgs.nixlore.dev>
In-Reply-To: <235392@nixpkgs.nixlore.dev>
References: <235392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235392/commits/4a8c1e64947e84b974201879f6353ed1b0b3b30e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.22.nix             | 6 ++++++
 pkgs/development/libraries/protobuf/3.24.nix             | 6 ++++++
 pkgs/development/libraries/protobuf/generic-v3-cmake.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                          | 1 +
 4 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/libraries/protobuf/3.22.nix
 create mode 100644 pkgs/development/libraries/protobuf/3.24.nix

diff --git a/pkgs/development/libraries/protobuf/3.22.nix b/pkgs/development/libraries/protobuf/3.22.nix
new file mode 100644
index 000000000000..2b5f21e46df1
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/3.22.nix
@@ -0,0 +1,6 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic-v3-cmake.nix ({
+  version = "3.22.5";
+  sha256 = "sha256-sbxl9uUFvTgczzdv7UkJHjACXYLF2FHGmhZEE8lFLs4=";
+} // args)
diff --git a/pkgs/development/libraries/protobuf/3.24.nix b/pkgs/development/libraries/protobuf/3.24.nix
new file mode 100644
index 000000000000..5534e16b17ac
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/3.24.nix
@@ -0,0 +1,6 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic-v3-cmake.nix ({
+  version = "3.24.1";
+  sha256 = "sha256-70gKH18Ak3TJisscj8JsbOJavOFxbWbVEtGjTXUlqSI=";
+} // args)
diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
index 384d2d0decb4..776c3de9d86d 100644
--- a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
@@ -81,6 +81,13 @@ let
     ] ++ lib.optionals (!stdenv.targetPlatform.isStatic) [
       "-Dprotobuf_BUILD_SHARED_LIBS=ON"
     ]
+    # Due to a bug in abseil, the tests fail to build from version 3.22
+    # Relevant issues:
+    #  - https://github.com/protocolbuffers/protobuf/issues/12201
+    #  - https://github.com/abseil/abseil-cpp/issues/1407
+    ++ lib.optionals (lib.versionAtLeast version "3.22") [
+      "-Dprotobuf_BUILD_TESTS=OFF"
+    ]
     # Tests fail to build on 32-bit platforms; fixed in 3.22
     # https://github.com/protocolbuffers/protobuf/issues/10418
     ++ lib.optional
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 517e400ec8c0..99765c74402d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24513,6 +24513,7 @@ with pkgs;
 
   protobuf = protobuf3_23;
 
+  protobuf3_24 = callPackage ../development/libraries/protobuf/3.24.nix { };
   protobuf3_23 = callPackage ../development/libraries/protobuf/3.23.nix { };
   protobuf3_21 = callPackage ../development/libraries/protobuf/3.21.nix {
     abseil-cpp = abseil-cpp_202103;
