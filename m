From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-jwt: fix reported version in cmake files
Date: Sat, 29 Apr 2023 08:33:01 +0000
Message-ID: <228868.patch.2c375c96f7b5@nixpkgs.nixlore.dev>
In-Reply-To: <228868@nixpkgs.nixlore.dev>
References: <228868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228868/commits/2c375c96f7b53e7a95c021c55ee8095fa338babc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cpp-jwt/default.nix       |  3 +++
 pkgs/development/libraries/cpp-jwt/fix-version.patch | 12 ++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/cpp-jwt/fix-version.patch

diff --git a/pkgs/development/libraries/cpp-jwt/default.nix b/pkgs/development/libraries/cpp-jwt/default.nix
index c2c24238b150..7f55913b85bf 100644
--- a/pkgs/development/libraries/cpp-jwt/default.nix
+++ b/pkgs/development/libraries/cpp-jwt/default.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-5hVsFanTCT/uLLXrnb2kMvmL6qs9RXVkvxdWaT6m4mk=";
   };
 
+  # fix reported version
+  patches = [ ./fix-version.patch ];
+
   cmakeFlags = [
     "-DCPP_JWT_USE_VENDORED_NLOHMANN_JSON=OFF"
     "-DCPP_JWT_BUILD_EXAMPLES=OFF"
diff --git a/pkgs/development/libraries/cpp-jwt/fix-version.patch b/pkgs/development/libraries/cpp-jwt/fix-version.patch
new file mode 100644
index 000000000000..d04525e15464
--- /dev/null
+++ b/pkgs/development/libraries/cpp-jwt/fix-version.patch
@@ -0,0 +1,12 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2f35431..f08eb22 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,5 +1,5 @@
+ cmake_minimum_required(VERSION 3.5.0)
+-project(cpp-jwt VERSION 1.2.0)
++project(cpp-jwt VERSION 1.4.0)
+ 
+ option(CPP_JWT_BUILD_EXAMPLES "build examples" ON)
+ option(CPP_JWT_BUILD_TESTS "build tests" ON)
+ 
\ No newline at end of file
