From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_efficient-compression-tool:_0.9.1_=E2=86=92_0.9.3?=
Date: Mon, 26 Dec 2022 14:02:27 +0000
Message-ID: <207833.patch.7f19ec42f3a7@nixpkgs.nixlore.dev>
In-Reply-To: <207833@nixpkgs.nixlore.dev>
References: <207833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207833/commits/7f19ec42f3a7258987cdc7556cd24a339668e0a4
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../efficient-compression-tool/default.nix    |  6 +++---
 .../use-nixpkgs-libpng.patch                  | 19 ++++++++++---------
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/compression/efficient-compression-tool/default.nix b/pkgs/tools/compression/efficient-compression-tool/default.nix
index 6a9615601276..5ace10a05199 100644
--- a/pkgs/tools/compression/efficient-compression-tool/default.nix
+++ b/pkgs/tools/compression/efficient-compression-tool/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "efficient-compression-tool";
-  version = "0.9.1";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "fhanau";
     repo = "Efficient-Compression-Tool";
     rev = "v${version}";
-    sha256 = "sha256-TSV5QXf6GuHAwQrde3Zo9MA1rtpAhtRg0UTzMkBnHB8=";
+    sha256 = "sha256-RcSEgDHFgbRL/1dEjauTQq/I3KWSjtx/F3sHHjvlG/8=";
     fetchSubmodules = true;
   };
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   patches = [ ./use-nixpkgs-libpng.patch ];
 
-  buildInputs = [ boost libpng  ];
+  buildInputs = [ boost libpng ];
 
   cmakeDir = "../src";
 
diff --git a/pkgs/tools/compression/efficient-compression-tool/use-nixpkgs-libpng.patch b/pkgs/tools/compression/efficient-compression-tool/use-nixpkgs-libpng.patch
index f165b2b95506..a033cdbfc474 100644
--- a/pkgs/tools/compression/efficient-compression-tool/use-nixpkgs-libpng.patch
+++ b/pkgs/tools/compression/efficient-compression-tool/use-nixpkgs-libpng.patch
@@ -1,8 +1,8 @@
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index d18843c..a9df1fb 100644
+index 409d9e7..6fe9dd9 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -8,11 +8,6 @@ if(NOT CMAKE_BUILD_TYPE)
+@@ -10,11 +10,6 @@ if(NOT CMAKE_BUILD_TYPE)
  	set(CMAKE_BUILD_TYPE Release)
  endif()
  
@@ -14,7 +14,7 @@ index d18843c..a9df1fb 100644
  add_executable(ect
  	main.cpp
  	gztools.cpp
-@@ -56,7 +51,6 @@ add_subdirectory(lodepng EXCLUDE_FROM_ALL)
+@@ -128,7 +123,6 @@ add_subdirectory(lodepng EXCLUDE_FROM_ALL)
  add_subdirectory(miniz EXCLUDE_FROM_ALL)
  add_subdirectory(zlib EXCLUDE_FROM_ALL)
  add_subdirectory(zopfli EXCLUDE_FROM_ALL)
@@ -23,7 +23,7 @@ index d18843c..a9df1fb 100644
  # Mozjpeg changes the install prefix if it thinks the current is defaulted
  set(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT FALSE)
 diff --git a/src/Makefile b/src/Makefile
-index cc24367..7aa9f0a 100755
+index 1451ab5..8336c63 100755
 --- a/src/Makefile
 +++ b/src/Makefile
 @@ -18,7 +18,7 @@ CXXSRC = support.cpp zopflipng.cpp zopfli/deflate.cpp zopfli/zopfli_gzip.cpp zop
@@ -37,8 +37,8 @@ index cc24367..7aa9f0a 100755
  bin: deps
 @@ -33,9 +33,6 @@ libz.a:
  	cd zlib/; \
- 	$(CC) $(UCFLAGS) -c adler32.c crc32.c deflate.c inffast.c inflate.c inftrees.c trees.c zutil.c gzlib.c gzread.c; \
- 	ar rcs ../libz.a adler32.o crc32.o deflate.o inffast.o inflate.o inftrees.o trees.o zutil.o gzlib.o gzread.o
+ 	$(CC) $(UCFLAGS) -c adler32.c crc32.c deflate.c inffast.c inflate.c inftrees.c trees.c zutil.c gzlib.c gzread.c inffast_chunk.c adler32_simd.c crc32_simd.c; \
+ 	ar rcs ../libz.a adler32.o crc32.o deflate.o inffast.o inflate.o inftrees.o trees.o zutil.o gzlib.o gzread.o inffast_chunk.o adler32_simd.o crc32_simd.o
 -libpng:
 -	cp pngusr.h libpng/pngusr.h
 -	make -C libpng/ -f scripts/makefile.linux-opt CC="$(CC)" CFLAGS="$(UCFLAGS) -DPNG_USER_CONFIG -Wno-macro-redefined" libpng.a
@@ -46,10 +46,10 @@ index cc24367..7aa9f0a 100755
  	cd mozjpeg/; \
  	export CC="$(CC)"; \
 diff --git a/src/optipng/CMakeLists.txt b/src/optipng/CMakeLists.txt
-index 1037a20..3c751e9 100644
+index b6a331d..dece143 100644
 --- a/src/optipng/CMakeLists.txt
 +++ b/src/optipng/CMakeLists.txt
-@@ -16,16 +16,14 @@ add_library(optipng
+@@ -16,7 +16,6 @@ add_library(optipng
  add_library(optipng::optipng ALIAS optipng)
  
  #make sure that we are using custom zlib and custom libpng options
@@ -57,8 +57,9 @@ index 1037a20..3c751e9 100644
  set(ZLIB_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/../zlib/ CACHE FILEPATH "custom zlib directory" FORCE)
  if(NOT WIN32)
  	add_compile_options(-Wno-macro-redefined)
+@@ -28,9 +27,8 @@ if(NOT MSVC)
+ 	set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -Wno-null-pointer-subtraction")
  endif()
- add_compile_definitions(PNG_USER_CONFIG)
  
 -add_subdirectory(../libpng libpng EXCLUDE_FROM_ALL)
  target_link_libraries(optipng
