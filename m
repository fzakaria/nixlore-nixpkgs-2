From: "mmsqe" <mavis@crypto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replace archive http-parser with llhttp
Date: Tue, 29 Aug 2023 02:14:01 +0000
Message-ID: <252068.patch.930e5c77e726@nixpkgs.nixlore.dev>
In-Reply-To: <252068@nixpkgs.nixlore.dev>
References: <252068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252068/commits/930e5c77e726190145f456ed82ef6ae44607b7ce
X-GitHub-Login: mmsqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/http-parser/build-shared.patch  | 30 ---------------
 .../libraries/http-parser/default.nix         | 38 -------------------
 pkgs/development/web/nodejs/nodejs.nix        |  6 +--
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 3 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/development/libraries/http-parser/build-shared.patch
 delete mode 100644 pkgs/development/libraries/http-parser/default.nix

diff --git a/pkgs/development/libraries/http-parser/build-shared.patch b/pkgs/development/libraries/http-parser/build-shared.patch
deleted file mode 100644
index 5922cdfb5848b..0000000000000
--- a/pkgs/development/libraries/http-parser/build-shared.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff -Naur http-parser-2.1-orig/http_parser.gyp http-parser-2.1/http_parser.gyp
---- http-parser-2.1-orig/http_parser.gyp	2013-03-26 18:35:20.000000000 -0400
-+++ http-parser-2.1/http_parser.gyp	2013-05-23 16:47:49.280488341 -0400
-@@ -21,7 +21,7 @@
-       },
-       'Release': {
-         'defines': [ 'NDEBUG' ],
--        'cflags': [ '-Wall', '-Wextra', '-O3' ],
-+        'cflags': [ '-Wall', '-Wextra', '-O3', '-fPIC' ],
-         'msvs_settings': {
-           'VCCLCompilerTool': {
-             'RuntimeLibrary': 0, # static release
-@@ -50,7 +50,7 @@
-   'targets': [
-     {
-       'target_name': 'http_parser',
--      'type': 'static_library',
-+      'type': 'shared_library',
-       'include_dirs': [ '.' ],
-       'direct_dependent_settings': {
-         'defines': [ 'HTTP_PARSER_STRICT=0' ],
-@@ -73,7 +73,7 @@
- 
-     {
-       'target_name': 'http_parser_strict',
--      'type': 'static_library',
-+      'type': 'shared_library',
-       'include_dirs': [ '.' ],
-       'direct_dependent_settings': {
-         'defines': [ 'HTTP_PARSER_STRICT=1' ],
diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
deleted file mode 100644
index 327121dc6b1bc..0000000000000
--- a/pkgs/development/libraries/http-parser/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch }:
-
-stdenv.mkDerivation rec {
-  pname = "http-parser";
-  version = "2.9.4";
-
-  src = fetchFromGitHub {
-    owner = "nodejs";
-    repo = "http-parser";
-    rev = "v${version}";
-    sha256 = "1vda4dp75pjf5fcph73sy0ifm3xrssrmf927qd1x8g3q46z0cv6c";
-  };
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error";
-  patches = [
-    ./build-shared.patch
-  ] ++ lib.optionals stdenv.isAarch32 [
-    # https://github.com/nodejs/http-parser/pull/510
-    (fetchpatch {
-      url = "https://github.com/nodejs/http-parser/commit/4f15b7d510dc7c6361a26a7c6d2f7c3a17f8d878.patch";
-      sha256 = "sha256-rZZMJeow3V1fTnjadRaRa+xTq3pdhZn/eJ4xjxEDoU4=";
-    })
-  ];
-  makeFlags = [ "DESTDIR=" "PREFIX=$(out)" ];
-  buildFlags = [ "library" ];
-  doCheck = true;
-  checkTarget = "test";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "An HTTP message parser written in C";
-    homepage = "https://github.com/nodejs/http-parser";
-    maintainers = with maintainers; [ matthewbauer ];
-    license = licenses.mit;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index bd90641c16f27..5c05623900219 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, openssl, python, zlib, libuv, util-linux, http-parser
+{ lib, stdenv, fetchurl, openssl, python, zlib, libuv, util-linux, llhttp
 , pkg-config, which, buildPackages
 # for `.pkgs` attribute
 , callPackage
@@ -21,7 +21,7 @@ let
 
   useSharedHttpParser = !stdenv.isDarwin && lib.versionOlder "${majorVersion}.${minorVersion}" "11.4";
 
-  sharedLibDeps = { inherit openssl zlib libuv; } // (lib.optionalAttrs useSharedHttpParser { inherit http-parser; });
+  sharedLibDeps = { inherit openssl zlib libuv; } // (lib.optionalAttrs useSharedHttpParser { inherit llhttp; });
 
   sharedConfigureFlags = lib.concatMap (name: [
     "--shared-${name}"
@@ -53,7 +53,7 @@ let
     depsBuildBuild = [ buildPackages.stdenv.cc openssl libuv zlib ];
 
     buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
-      ++ [ zlib libuv openssl http-parser icu ];
+      ++ [ zlib libuv openssl llhttp icu ];
 
     nativeBuildInputs = [ which pkg-config python ]
       ++ lib.optionals stdenv.isDarwin [ xcbuild ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e6c51c7507f8..1fde10bb108d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22131,8 +22131,6 @@ with pkgs;
 
   htmlcxx = callPackage ../development/libraries/htmlcxx { };
 
-  http-parser = callPackage ../development/libraries/http-parser { };
-
   httpref = callPackage ../development/tools/misc/httpref { };
 
   hubble = callPackage ../applications/networking/cluster/hubble { };
