From: "Harald Hoyer" <harald@hoyer.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sgx-azure-dcap-client: 1.12.1 -> 1.12.3
Date: Wed, 12 Jul 2023 16:10:30 +0000
Message-ID: <243098.patch.93fa79decd83@nixpkgs.nixlore.dev>
In-Reply-To: <243098@nixpkgs.nixlore.dev>
References: <243098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243098/commits/93fa79decd8305c6a8bd55b683ac98207e7da35f
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/microsoft/Azure-DCAP-Client/releases/tag/1.12.3

Signed-off-by: Harald Hoyer <harald@hoyer.xyz>
---
 .../linux/sgx/azure-dcap-client/default.nix      | 16 ++++++++++++++--
 .../sgx/azure-dcap-client/missing-include.patch  | 12 ++++++++++++
 .../linux/sgx/azure-dcap-client/test-suite.nix   |  1 +
 3 files changed, 27 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/sgx/azure-dcap-client/missing-include.patch

diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
index cd3d2f94d6f3..c35b408bc0a7 100644
--- a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
+++ b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , lib
 , curl
+, dos2unix
 , nlohmann_json
 , openssl
 , pkg-config
@@ -34,25 +35,36 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "azure-dcap-client";
-  version = "1.12.1";
+  version = "1.12.3";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = pname;
     rev = version;
-    hash = "sha256-q0dI4WdA1ue4sw+QfSherh31Ldf9gnhoft66o3E9gnU=";
+    hash = "sha256-zTDaICsSPXctgFRCZBiZwXV9dLk2pFL9kp5a8FkiTZA=";
   };
 
+  outputs = [ "out" "dev" ];
+
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
+    dos2unix
     curl
     nlohmann_json
     openssl
   ];
 
+  prePatch = ''
+    dos2unix src/Linux/*.cpp
+  '';
+
+  patches = [
+    ./missing-include.patch
+  ];
+
   postPatch = ''
     mkdir -p src/Linux/ext/intel
     find -L '${headers}' -type f -exec ln -s {} src/Linux/ext/intel \;
diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/missing-include.patch b/pkgs/os-specific/linux/sgx/azure-dcap-client/missing-include.patch
new file mode 100644
index 000000000000..c1775db76dc0
--- /dev/null
+++ b/pkgs/os-specific/linux/sgx/azure-dcap-client/missing-include.patch
@@ -0,0 +1,12 @@
+diff --git a/src/Linux/local_cache.cpp b/src/Linux/local_cache.cpp
+index fe48b90..aa91cb8 100644
+--- a/src/Linux/local_cache.cpp
++++ b/src/Linux/local_cache.cpp
+@@ -6,6 +6,7 @@
+ #include <algorithm>
+ #include <cstring>
+ #include <mutex>
++#include <stdexcept>
+ 
+ #include <fcntl.h>
+ #include <ftw.h>
diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/test-suite.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/test-suite.nix
index 1e4432ecc642..c5f7bfbafa78 100644
--- a/pkgs/os-specific/linux/sgx/azure-dcap-client/test-suite.nix
+++ b/pkgs/os-specific/linux/sgx/azure-dcap-client/test-suite.nix
@@ -11,6 +11,7 @@ sgx-azure-dcap-client.overrideAttrs (old: {
 
   patches = [
     ./tests-missing-includes.patch
+    ./missing-include.patch
   ];
 
   buildFlags = [
