From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonflydb: 0.1.0 -> 1.6.1; fix build
Date: Sat, 15 Jul 2023 11:13:20 +0000
Message-ID: <243300.rc1264386894@nixpkgs.nixlore.dev>
In-Reply-To: <243300.rc1263663223@nixpkgs.nixlore.dev>
References: <243300@nixpkgs.nixlore.dev> <243300.rc1263663223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243300#discussion_r1264386894
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/dragonflydb/default.nix b/pkgs/servers/nosql/dragonflydb/default.nix
> @@ -22,56 +23,100 @@
> [...]
>      repo = "dragonfly";
>      rev = "v${version}";
> -    hash = "sha256-P6WMW/n+VezWDXGagT4B+ZYyCp8oufDV6MTrpKpLZcs=";
> +    hash = "sha256-D5HVa20P8qtG8IAjWw1PFHQG7MeC9b/LFNE4djaY8jU=";
>      fetchSubmodules = true;
>    };
>  
> +  mimalloc = fetchFromGitHub {

Yeah, if it uses internal stuff then doing that is not a good idea.

This patch would get it to work with the re-flex and abseil builds from nixpkgs (the relevant cmake calls to import installed libraries/programs are find_library and find_program):
```diff
diff --git a/pkgs/servers/nosql/dragonflydb/cmake-fixes.patch b/pkgs/servers/nosql/dragonflydb/cmake-fixes.patch
index 87740f105fe4..4b5762f0024c 100644
--- a/pkgs/servers/nosql/dragonflydb/cmake-fixes.patch
+++ b/pkgs/servers/nosql/dragonflydb/cmake-fixes.patch
@@ -20,16 +20,32 @@ index 78c3058..0077eb8 100644
  )
  
  FetchContent_GetProperties(benchmark)
-@@ -176,7 +176,7 @@ endif ()
+@@ -173,35 +173,13 @@
+     add_subdirectory(${benchmark_SOURCE_DIR} ${benchmark_BINARY_DIR})
+ endif ()
  
- FetchContent_Declare(
-   abseil_cpp
+-
+-FetchContent_Declare(
+-  abseil_cpp
 -  URL https://github.com/abseil/abseil-cpp/archive/20230125.2.tar.gz
-+  DOWNLOAD_COMMAND true
- )
+-)
+-
+-FetchContent_GetProperties(abseil_cpp)
+-if(NOT abseil_cpp_POPULATED)
+-  FetchContent_Populate(abseil_cpp)
+-  set(BUILD_TESTING OFF CACHE INTERNAL "")
+-  set(ABSL_PROPAGATE_CXX_STD ON CACHE INTERNAL "")
+-
+-  # If we want to override a variable in a subproject, we can temporary change the var
+-  # and then restore it if we use it ourselves.
+-  set(CMAKE_CXX_FLAGS_RELEASE_OLD ${CMAKE_CXX_FLAGS_RELEASE})
+-  set(CMAKE_CXX_FLAGS_RELEASE "-O3 -DNDEBUG")
+-  add_subdirectory(${abseil_cpp_SOURCE_DIR} ${abseil_cpp_BINARY_DIR})
+-  set(CMAKE_CXX_FLAGS_RELEASE ${CMAKE_CXX_FLAGS_RELEASE_OLD})
+-endif()
++find_package(absl REQUIRED)
  
- FetchContent_GetProperties(abseil_cpp)
-@@ -197,11 +197,7 @@ set(FETCHCONTENT_UPDATES_DISCONNECTED_GLOG ON CACHE BOOL "")
+ set(FETCHCONTENT_UPDATES_DISCONNECTED_GLOG ON CACHE BOOL "")
  
  FetchContent_Declare(
    glog
@@ -42,7 +58,7 @@ index 78c3058..0077eb8 100644
  )
  
  FetchContent_GetProperties(glog)
-@@ -253,8 +249,7 @@ endif()
+@@ -253,8 +231,7 @@
  
  add_third_party(
    gperf
@@ -52,7 +68,7 @@ index 78c3058..0077eb8 100644
    GIT_SHALLOW TRUE
    PATCH_COMMAND autoreconf -i   # update runs every time for some reason
    # CMAKE_PASS_FLAGS "-DGPERFTOOLS_BUILD_HEAP_PROFILER=OFF -DGPERFTOOLS_BUILD_HEAP_CHECKER=OFF \
-@@ -279,9 +274,7 @@ set(MIMALLOC_INCLUDE_DIR ${THIRD_PARTY_LIB_DIR}/mimalloc/include)
+@@ -279,9 +256,7 @@
  set (MIMALLOC_PATCH_COMMAND patch -p1 -d ${THIRD_PARTY_DIR}/mimalloc/ -i ${CMAKE_CURRENT_LIST_DIR}/../patches/mimalloc-v2.0.9.patch)
  
   add_third_party(mimalloc
@@ -63,7 +79,7 @@ index 78c3058..0077eb8 100644
     PATCH_COMMAND "${MIMALLOC_PATCH_COMMAND}"
     # -DCMAKE_BUILD_TYPE=Release
     # Add -DCMAKE_BUILD_TYPE=Debug -DCMAKE_C_FLAGS=-O0 to debug
-@@ -297,7 +290,7 @@ set (MIMALLOC_PATCH_COMMAND patch -p1 -d ${THIRD_PARTY_DIR}/mimalloc/ -i ${CMAKE
+@@ -297,7 +272,7 @@
  )
  
  add_third_party(jemalloc
@@ -72,16 +88,16 @@ index 78c3058..0077eb8 100644
    PATCH_COMMAND ./autogen.sh
    CONFIGURE_COMMAND <SOURCE_DIR>/configure --prefix=${THIRD_PARTY_LIB_DIR}/jemalloc --with-jemalloc-prefix=je_ --disable-libdl
  )
-@@ -305,7 +298,7 @@ add_third_party(jemalloc
+@@ -305,7 +280,7 @@
  
  add_third_party(
    xxhash
 -  URL https://github.com/Cyan4973/xxHash/archive/v0.8.1.tar.gz
 +  DOWNLOAD_COMMAND true
- 
+
    # A bug in xxhash 0.8.1 that searches for a file that doesn't exist
    PATCH_COMMAND touch <SOURCE_DIR>/xxhsum.1
-@@ -316,17 +309,14 @@ add_third_party(
+@@ -316,17 +291,14 @@
  
  add_third_party(
    uring
@@ -101,7 +117,7 @@ index 78c3058..0077eb8 100644
    CMAKE_PASS_FLAGS "-DRAPIDJSON_BUILD_TESTS=OFF -DRAPIDJSON_BUILD_EXAMPLES=OFF \
                      -DRAPIDJSON_BUILD_DOC=OFF"
    LIB "none"
-@@ -334,7 +324,7 @@ add_third_party(
+@@ -334,7 +306,7 @@
  
  add_third_party(
    cares
@@ -123,7 +139,7 @@ index 50ce1e5..fbe5bdf 100644
    PATCH_COMMAND patch -p1 -i "${CMAKE_SOURCE_DIR}/patches/lua-v5.4.4.patch"
    CONFIGURE_COMMAND echo
    BUILD_IN_SOURCE 1
-@@ -47,13 +47,14 @@ endfunction()
+@@ -47,28 +47,23 @@
  
  add_third_party(
    dconv
@@ -133,14 +149,14 @@ index 50ce1e5..fbe5bdf 100644
    LIB libdouble-conversion.a
  )
  
- add_third_party(
-   reflex
+-add_third_party(
+-  reflex
 -  URL https://github.com/Genivia/RE-flex/archive/refs/tags/v3.3.2.tar.gz
-+  DOWNLOAD_COMMAND true
-   CONFIGURE_COMMAND <SOURCE_DIR>/configure --disable-avx --prefix=${THIRD_PARTY_LIB_DIR}/reflex
- )
- 
-@@ -61,14 +62,14 @@ set(REFLEX "${THIRD_PARTY_LIB_DIR}/reflex/bin/reflex")
+-  CONFIGURE_COMMAND <SOURCE_DIR>/configure --disable-avx --prefix=${THIRD_PARTY_LIB_DIR}/reflex
+-)
+-
+-set(REFLEX "${THIRD_PARTY_LIB_DIR}/reflex/bin/reflex")
++find_program(REFLEX reflex REQUIRED)
  
  add_third_party(
    jsoncons
@@ -157,3 +173,25 @@ index 50ce1e5..fbe5bdf 100644
  
    BUILD_IN_SOURCE 1
    CONFIGURE_COMMAND echo skip
+@@ -119,7 +114,7 @@
+ 
+            COMMAND ${REFLEX} -o ${gen_dir}/${name}.cc  --unicode --header-file=${gen_dir}/${name}.h
+                              --bison-complete  --bison-locations  ${_in}
+-           DEPENDS ${_in} reflex_project
++           DEPENDS ${_in}
+            WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
+            COMMENT "Generating lexer from ${name}.lex" VERBATIM)
+ 
+diff -Naur a/src/core/search/CMakeLists.txt b/src/core/search/CMakeLists.txt
+--- a/src/core/search/CMakeLists.txt
++++ b/src/core/search/CMakeLists.txt
+@@ -5,7 +5,8 @@
+ 
+ add_library(query_parser ast_expr.cc query_driver.cc search.cc indices.cc vector.cc compressed_sorted_set.cc
+     ${gen_dir}/parser.cc ${gen_dir}/lexer.cc)
+-target_link_libraries(query_parser base absl::strings TRDP::reflex)
++target_link_libraries(query_parser base absl::strings ${REFLEX_LIBRARY})
++target_include_directories(query_parser PRIVATE ${REFLEX_INCLUDE})
+ cxx_test(compressed_sorted_set_test query_parser LABELS DFLY)
+ cxx_test(search_parser_test query_parser LABELS DFLY)
+ cxx_test(search_test query_parser LABELS DFLY)
diff --git a/pkgs/servers/nosql/dragonflydb/default.nix b/pkgs/servers/nosql/dragonflydb/default.nix
index 72d269d3d4ee..67392062355a 100644
--- a/pkgs/servers/nosql/dragonflydb/default.nix
+++ b/pkgs/servers/nosql/dragonflydb/default.nix
@@ -70,12 +70,10 @@ stdenv.mkDerivation {
     mkdir -p ./build/{third_party,_deps} ./build/third_party/cares
 
     ln -s ${double-conversion.src} ./build/third_party/dconv
-    ln -s ${re-flex.src} ./build/third_party/reflex
     ln -s ${jsoncons} ./build/third_party/jsoncons
     ln -s ${rapidjson.src} ./build/third_party/rapidjson
     ln -s ${gtest.src} ./build/_deps/gtest-src
     ln -s ${gbenchmark.src} ./build/_deps/benchmark-src
-    ln -s ${abseil-cpp.src} ./build/_deps/abseil_cpp-src
 
     tar xvf ${c-ares.src} --strip-components=1 -C ./build/third_party/cares
 
@@ -114,9 +112,11 @@ stdenv.mkDerivation {
     cmake
     ninja
     bison
+    re-flex
   ];
 
   buildInputs = [
+    abseil-cpp
     boost
     libunwind
     libtool
@@ -128,6 +128,9 @@ stdenv.mkDerivation {
   cmakeFlags = [
     "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
     "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
+    # re-flex doesn't include a cmake-config/pkgconfig file
+    "-DREFLEX_LIBRARY=${re-flex}/lib/libreflex.a"
+    "-DREFLEX_INCLUDE=${re-flex}/include"
   ];
 
   ninjaFlags = [ "dragonfly" ];

```
