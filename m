From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sgx-sdk, sgx-psw: add `debug` argument
Date: Sat, 04 Dec 2021 14:27:23 +0000
Message-ID: <148593.patch.92c24a12a778@nixpkgs.nixlore.dev>
In-Reply-To: <148593@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593/commits/92c24a12a778a7975013e15a89445dfd55c7a126
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx/psw/default.nix | 7 +++++++
 pkgs/os-specific/linux/sgx/sdk/default.nix | 8 +++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
index 8331694d2393..0500dc149c26 100644
--- a/pkgs/os-specific/linux/sgx/psw/default.nix
+++ b/pkgs/os-specific/linux/sgx/psw/default.nix
@@ -14,6 +14,7 @@
 , systemd
 , util-linux
 , which
+, debug ? false
 }:
 stdenv.mkDerivation rec {
   inherit (sgx-sdk) version versionTag src;
@@ -57,6 +58,10 @@ stdenv.mkDerivation rec {
     protobuf
   ];
 
+  hardeningDisable = lib.optionals debug [
+    "fortify"
+  ];
+
   postPatch = ''
     # https://github.com/intel/linux-sgx/pull/730
     substituteInPlace buildenv.mk --replace '/bin/cp' 'cp'
@@ -84,6 +89,8 @@ stdenv.mkDerivation rec {
 
   buildFlags = [
     "psw_install_pkg"
+  ] ++ lib.optionals debug [
+    "DEBUG=1"
   ];
 
   installFlags = [
diff --git a/pkgs/os-specific/linux/sgx/sdk/default.nix b/pkgs/os-specific/linux/sgx/sdk/default.nix
index cb9d140e4edd..e08511272af3 100644
--- a/pkgs/os-specific/linux/sgx/sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx/sdk/default.nix
@@ -21,13 +21,13 @@
 , validatePkgConfig
 , writeShellScript
 , writeText
+, debug ? false
 }:
-with lib;
 stdenv.mkDerivation rec {
   pname = "sgx-sdk";
   version = "2.14.100.2";
 
-  versionTag = concatStringsSep "." (take 2 (splitVersion version));
+  versionTag = lib.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
 
   src = fetchFromGitHub {
     owner = "intel";
@@ -140,6 +140,8 @@ stdenv.mkDerivation rec {
 
   buildFlags = [
     "sdk_install_pkg"
+  ] ++ lib.optionals debug [
+    "DEBUG=1"
   ];
 
   enableParallelBuilding = true;
@@ -264,7 +266,7 @@ stdenv.mkDerivation rec {
 
   passthru.tests = callPackage ./samples.nix { };
 
-  meta = {
+  meta = with lib; {
     description = "Intel SGX SDK for Linux built with IPP Crypto Library";
     homepage = "https://github.com/intel/linux-sgx";
     maintainers = with maintainers; [ sbellem arturcygan veehaitch ];
