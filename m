From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf3_21: 3.21.12 -> 21.12, update versioning scheme
Date: Wed, 14 Sep 2022 16:21:04 +0000
Message-ID: <191207.patch.3efc2548381f@nixpkgs.nixlore.dev>
In-Reply-To: <191207@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207/commits/3efc2548381f1704d2fcb5c4a9784ff47e46feba
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/21.nix               | 6 ++++++
 pkgs/development/libraries/protobuf/3.21.nix             | 6 ------
 pkgs/development/libraries/protobuf/generic-v3-cmake.nix | 2 +-
 pkgs/top-level/all-packages.nix                          | 5 ++++-
 4 files changed, 11 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/libraries/protobuf/21.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.21.nix

diff --git a/pkgs/development/libraries/protobuf/21.nix b/pkgs/development/libraries/protobuf/21.nix
new file mode 100644
index 000000000000..8256bdb9859c
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/21.nix
@@ -0,0 +1,6 @@
+{ callPackage, abseil-cpp, ... }:
+
+callPackage ./generic-v3-cmake.nix {
+  version = "21.12";
+  sha256 = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";
+}
diff --git a/pkgs/development/libraries/protobuf/3.21.nix b/pkgs/development/libraries/protobuf/3.21.nix
deleted file mode 100644
index fe85be8cf022..000000000000
--- a/pkgs/development/libraries/protobuf/3.21.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic-v3-cmake.nix ({
-  version = "3.21.12";
-  sha256 = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";
-} // args)
diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
index dfe2a6d7a965..a01fec5d3a0a 100644
--- a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
@@ -46,7 +46,7 @@ let
         --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
     '';
 
-    patches = lib.optionals (lib.versionOlder version "3.22") [
+    patches = lib.optionals (lib.versionOlder version "22") [
       # fix protobuf-targets.cmake installation paths, and allow for CMAKE_INSTALL_LIBDIR to be absolute
       # https://github.com/protocolbuffers/protobuf/pull/10090
       (fetchpatch {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8f4683c16e0..666726fb8b37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23080,7 +23080,10 @@ with pkgs;
 
   protobuf = protobuf3_21;
 
-  protobuf3_21 = callPackage ../development/libraries/protobuf/3.21.nix { };
+  # Versioning for protobuf changed scheme during 3.21.x releases
+  # See: https://developers.google.com/protocol-buffers/docs/news/2022-05-06
+  protobuf_21 = callPackage ../development/libraries/protobuf/21.nix { };
+  protobuf3_21 = protobuf_21;
   protobuf3_20 = callPackage ../development/libraries/protobuf/3.20.nix { };
   protobuf3_19 = callPackage ../development/libraries/protobuf/3.19.nix { };
   protobuf3_17 = callPackage ../development/libraries/protobuf/3.17.nix { };
