From: "Harald Hoyer" <harald@hoyer.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sgx-sdk: 2.21 -> 2.23
Date: Wed, 12 Jul 2023 16:10:27 +0000
Message-ID: <243098.patch.cd45c60176cc@nixpkgs.nixlore.dev>
In-Reply-To: <243098@nixpkgs.nixlore.dev>
References: <243098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243098/commits/cd45c60176cc0e110d559833ef139687d2f6c011
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
<https://github.com/intel/linux-sgx/releases/tag/sgx_2.23>

sgx-sdk/ipp-crypto: 2021.9 -> 2021.10

* disable timestamp in zip file in the CppMicroServices for
  reproducible builds
---
 .../sgx/sdk/CppMicroServices-no-mtime.patch   | 26 +++++++++++++++++++
 pkgs/os-specific/linux/sgx/sdk/default.nix    | 22 +++++++++++++---
 pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix |  6 +++--
 3 files changed, 49 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/os-specific/linux/sgx/sdk/CppMicroServices-no-mtime.patch

diff --git a/pkgs/os-specific/linux/sgx/sdk/CppMicroServices-no-mtime.patch b/pkgs/os-specific/linux/sgx/sdk/CppMicroServices-no-mtime.patch
new file mode 100644
index 000000000000..84233671d8fe
--- /dev/null
+++ b/pkgs/os-specific/linux/sgx/sdk/CppMicroServices-no-mtime.patch
@@ -0,0 +1,26 @@
+diff --git a/external/CppMicroServices/framework/src/bundle/BundleResourceContainer.cpp b/external/CppMicroServices/framework/src/bundle/BundleResourceContainer.cpp
+index aee499e9..13fa89d4 100644
+--- a/external/CppMicroServices/framework/src/bundle/BundleResourceContainer.cpp
++++ b/external/CppMicroServices/framework/src/bundle/BundleResourceContainer.cpp
+@@ -105,7 +105,7 @@ bool BundleResourceContainer::GetStat(int index,
+                    const_cast<mz_zip_archive*>(&m_ZipArchive), index)
+                    ? true
+                    : false;
+-    stat.modifiedTime = zipStat.m_time;
++    stat.modifiedTime = 0;
+     stat.crc32 = zipStat.m_crc32;
+     // This will limit the size info from uint64 to uint32 on 32-bit
+     // architectures. We don't care because we assume resources > 2GB
+diff --git a/external/CppMicroServices/third_party/miniz.c b/external/CppMicroServices/third_party/miniz.c
+index 6b0ebd7a..fa2aebca 100644
+--- a/external/CppMicroServices/third_party/miniz.c
++++ b/external/CppMicroServices/third_party/miniz.c
+@@ -170,7 +170,7 @@
+ // If MINIZ_NO_TIME is specified then the ZIP archive functions will not be able to get the current time, or
+ // get/set file times, and the C run-time funcs that get/set times won't be called.
+ // The current downside is the times written to your archives will be from 1979.
+-//#define MINIZ_NO_TIME
++#define MINIZ_NO_TIME
+ 
+ // Define MINIZ_NO_ARCHIVE_APIS to disable all ZIP archive API's.
+ //#define MINIZ_NO_ARCHIVE_APIS
diff --git a/pkgs/os-specific/linux/sgx/sdk/default.nix b/pkgs/os-specific/linux/sgx/sdk/default.nix
index 2570406a7112..7a22a9bafc15 100644
--- a/pkgs/os-specific/linux/sgx/sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx/sdk/default.nix
@@ -27,15 +27,15 @@
 stdenv.mkDerivation rec {
   pname = "sgx-sdk";
   # Version as given in se_version.h
-  version = "2.21.100.1";
+  version = "2.23.100.2";
   # Version as used in the Git tag
-  versionTag = "2.21";
+  versionTag = "2.23";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "linux-sgx";
     rev = "sgx_${versionTag}";
-    hash = "sha256-Yo2G0H0XUI2p9W7lDRLkFHw2t8X1220brGohQJ0r2WY=";
+    hash = "sha256-i+fE6xKiuljG8LY8TIHgrW15DVpdp46bZdNo/BjgT/I=";
     fetchSubmodules = true;
   };
 
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
   '';
 
   patches = [
+    # no timestamp in mini zip archives
+    ./CppMicroServices-no-mtime.patch
     # Fix missing pthread_compat.h, see https://github.com/intel/linux-sgx/pull/784
     (fetchpatch {
       url = "https://github.com/intel/linux-sgx/commit/254b58f922a6bd49c308a4f47f05f525305bd760.patch";
@@ -78,6 +80,20 @@ stdenv.mkDerivation rec {
         || git apply ../sgx_protobuf.patch --check -R
     popd
 
+    pushd external/cbor
+      cp -r libcbor sgx_libcbor
+    popd
+
+    pushd external/cbor/libcbor
+      git apply ../raw_cbor.patch >/dev/null 2>&1 \
+        || git apply ../raw_cbor.patch --check -R
+    popd
+
+    pushd external/cbor/sgx_libcbor
+      git apply ../sgx_cbor.patch >/dev/null 2>&1 \
+        || git apply ../sgx_cbor.patch --check -R
+    popd
+
     ./external/sgx-emm/create_symlink.sh
   '';
 
diff --git a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
index 5a4c941a22b9..df7600c1da11 100644
--- a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
+++ b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
@@ -2,19 +2,20 @@
 , fetchFromGitHub
 , cmake
 , nasm
+, ninja
 , openssl
 , python3
 , extraCmakeFlags ? [ ]
 }:
 gcc11Stdenv.mkDerivation rec {
   pname = "ipp-crypto";
-  version = "2021.9.0";
+  version = "2021.10.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "ipp-crypto";
     rev = "ippcp_${version}";
-    hash = "sha256-+ITnxyrkDQp4xRa+PVzXdYsSkI5sMNwQGfGU+lFJ6co=";
+    hash = "sha256-DfXsJ+4XqyjCD+79LUD53Cx8D46o1a4fAZa2UxGI1Xg=";
   };
 
   cmakeFlags = [ "-DARCH=intel64" ] ++ extraCmakeFlags;
@@ -22,6 +23,7 @@ gcc11Stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     nasm
+    ninja
     openssl
     python3
   ];
