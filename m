From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srcml: remove
Date: Thu, 21 Jul 2022 17:14:25 +0000
Message-ID: <182359.patch.9910ecd69236@nixpkgs.nixlore.dev>
In-Reply-To: <182359@nixpkgs.nixlore.dev>
References: <182359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182359/commits/9910ecd692368bc7edfd3bd6d0495e878a3a957c
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/srcml/default.nix      | 34 -------------------
 .../version-management/srcml/gcc6.patch       | 26 --------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 4 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/version-management/srcml/default.nix
 delete mode 100644 pkgs/applications/version-management/srcml/gcc6.patch

diff --git a/pkgs/applications/version-management/srcml/default.nix b/pkgs/applications/version-management/srcml/default.nix
deleted file mode 100644
index 60260ee4de31..000000000000
--- a/pkgs/applications/version-management/srcml/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchurl, cmake, libxml2, libxslt, boost, libarchive, python2, antlr2,
-  curl
-}:
-
-with lib;
-
-stdenv.mkDerivation rec {
-  version = "0.9.5_beta";
-  pname = "srcml";
-
-  src = fetchurl {
-    url = "http://www.sdml.cs.kent.edu/lmcrs/srcML-${version}-src.tar.gz";
-    sha256 = "13pswdi75qjsw7z75lz7l3yjsvb58drihla2mwj0f9wfahaj3pam";
-  };
-
-  prePatch = ''
-    patchShebangs .
-    substituteInPlace CMake/install.cmake --replace /usr/local $out
-    '';
-
-  patches = [
-    ./gcc6.patch
-  ];
-
-  nativeBuildInputs = [ cmake antlr2 ];
-  buildInputs = [ libxml2 libxslt boost libarchive python2 curl ];
-
-  meta = {
-    description = "Infrastructure for exploration, analysis, and manipulation of source code";
-    homepage = "https://www.srcml.org";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ leenaars ];
-  };
-}
diff --git a/pkgs/applications/version-management/srcml/gcc6.patch b/pkgs/applications/version-management/srcml/gcc6.patch
deleted file mode 100644
index 7cd596d9ea78..000000000000
--- a/pkgs/applications/version-management/srcml/gcc6.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git i/CMake/config.cmake w/CMake/config.cmake
-index 28f8047..c596cf8 100644
---- i/CMake/config.cmake
-+++ w/CMake/config.cmake
-@@ -95,7 +95,7 @@ else()
-     find_package(LibXml2 REQUIRED)
-     find_package(CURL REQUIRED)
-     set(Boost_NO_BOOST_CMAKE ON)
--    set(Boost_USE_STATIC_LIBS ON)
-+    set(Boost_USE_STATIC_LIBS OFF)
-     find_package(Boost COMPONENTS program_options filesystem system thread regex date_time REQUIRED)
- 
-     # add include directories
-diff --git i/src/libsrcml/srcml_reader_handler.hpp w/src/libsrcml/srcml_reader_handler.hpp
-index 0b23fed..c02dfef 100644
---- i/src/libsrcml/srcml_reader_handler.hpp
-+++ w/src/libsrcml/srcml_reader_handler.hpp
-@@ -456,7 +456,7 @@ public :
- 
-             if(uri == SRCML_CPP_NS_URI) {
- 
--                if(archive->language != 0) {
-+                if(srcml_check_language(archive->language->c_str()) != 0) {
- 
-                     if(*archive->language == "C++" || *archive->language == "C" || *archive->language == "Objective-C")
-                         archive->options |= SRCML_OPTION_CPP | SRCML_OPTION_CPP_NOMACRO;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bf0a61c3c2e8..db1f295e14a1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1337,6 +1337,7 @@ mapAliases ({
   sqlite3_analyzer = throw "'sqlite3_analyzer' has been renamed to/replaced by 'sqlite-analyzer'"; # Converted to throw 2022-02-22
   sqliteInteractive = throw "'sqliteInteractive' has been renamed to/replaced by 'sqlite-interactive'"; # Converted to throw 2022-02-22
   squid4 = squid;  # added 2019-08-22
+  srcml = throw "'srcml' has been removed: abandoned by upstream"; # Added 2022-07-21
   sshfsFuse = throw "'sshfsFuse' has been renamed to/replaced by 'sshfs-fuse'"; # Converted to throw 2022-02-22
   ssmtp = throw "'ssmtp' has been removed due to the software being unmaintained. 'msmtp' can be used as a replacement"; # Added 2022-04-17
   stanchion = throw "Stanchion was part of riak-cs which is not maintained anymore"; # added 2020-10-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e65d7719fae..207ca0223234 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10789,8 +10789,6 @@ with pkgs;
 
   squashfuse = callPackage ../tools/filesystems/squashfuse { };
 
-  srcml = callPackage ../applications/version-management/srcml { };
-
   srt-live-server = callPackage ../applications/video/srt-live-server { };
 
   srt-to-vtt-cl = callPackage ../tools/cd-dvd/srt-to-vtt-cl { };
