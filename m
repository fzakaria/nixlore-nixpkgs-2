From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/99] libiio: 0.21 -> 0.23
Date: Mon, 09 May 2022 08:38:04 +0000
Message-ID: <172150.patch.df99db84df41@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150/commits/df99db84df41f32f6ee63071c2671d0274e5852f
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cmake-fix-libxml2-find-package.patch      | 22 +++++++++----------
 pkgs/development/libraries/libiio/default.nix |  8 +++++--
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch b/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch
index 25345bef90c4..034f6d32c7d1 100644
--- a/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch
+++ b/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch
@@ -1,13 +1,13 @@
 diff --color -ur a/CMakeLists.txt b/CMakeLists.txt
---- a/CMakeLists.txt	2021-05-30 13:46:22.256040282 +0200
-+++ b/CMakeLists.txt	2021-05-30 14:15:42.530181216 +0200
-@@ -333,7 +333,7 @@
- # So, try first to find the CMake module provided by libxml2 package, then fallback
- # on the CMake's FindLibXml2.cmake module (which can lack some definition, especially
- # in static build case).
--find_package(LibXml2 QUIET NO_MODULE)
-+find_package(LibXml2 QUIET MODULE)
- if(DEFINED LIBXML2_VERSION_STRING)
- 	set(LIBXML2_FOUND ON)
- 	set(LIBXML2_INCLUDE_DIR ${LIBXML2_INCLUDE_DIRS})
+--- a/CMakeLists.txt	2022-06-02 02:57:01.503340155 +0300
++++ b/CMakeLists.txt	2022-06-02 02:54:33.726941188 +0300
+@@ -378,7 +378,7 @@
+ 	# So, try first to find the CMake module provided by libxml2 package, then fallback
+ 	# on the CMake's FindLibXml2.cmake module (which can lack some definition, especially
+ 	# in static build case).
+-	find_package(LibXml2 QUIET NO_MODULE)
++	find_package(LibXml2 QUIET MODULE)
+ 	if(DEFINED LIBXML2_VERSION_STRING)
+ 		set(LIBXML2_FOUND ON)
+ 		set(LIBXML2_INCLUDE_DIR ${LIBXML2_INCLUDE_DIRS})
 Seulement dans b: good.patch
diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index e704076ab57a..400da08cab32 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -6,13 +6,15 @@
 , libxml2
 , python
 , libusb1
+, avahi
+, libaio
 , runtimeShell
 , lib
 }:
 
 stdenv.mkDerivation rec {
   pname = "libiio";
-  version = "0.21";
+  version = "0.23";
 
   outputs = [ "out" "lib" "dev" "python" ];
 
@@ -20,7 +22,7 @@ stdenv.mkDerivation rec {
     owner = "analogdevicesinc";
     repo = "libiio";
     rev = "v${version}";
-    sha256 = "0psw67mzysdb8fkh8xpcwicm7z94k8plkcc8ymxyvl6inshq0mc7";
+    sha256 = "0awny9zb43dcnxa5jpxay2zxswydblnbn4x6vi5mlw1r48pzhjf8";
   };
 
   # Revert after https://github.com/NixOS/nixpkgs/issues/125008 is
@@ -37,6 +39,8 @@ stdenv.mkDerivation rec {
     python
     libxml2
     libusb1
+    avahi
+    libaio
   ] ++ lib.optional python.isPy3k python.pkgs.setuptools;
 
   cmakeFlags = [
