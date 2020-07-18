From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.10.2
Date: Sat, 18 Jul 2020 14:35:32 +0000
Message-ID: <93363.rc456795852@nixpkgs.nixlore.dev>
In-Reply-To: <93363.rc456756254@nixpkgs.nixlore.dev>
References: <93363@nixpkgs.nixlore.dev> <93363.rc456756254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93363#discussion_r456795852
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -6,37 +6,26 @@
> [...]
> -      sha256 = "1f2wg9kqlmf2hiiihmbp8m5fr2wnn7896g6i9yg9hdgi40pw30w6";
> -    })
> -  ];
> -
> -  postPatch = ''
> -    substituteInPlace CMakeLists.txt --replace "find_package(zlib " "find_package(ZLIB "
> -  '';
> +  propagatedBuildInputs = [ bzip2 lz4 snappy zlib zstd ];

This is not yet resolved. The build creates incorrect CMake files. You need to apply this diff:

```diff
diff --git a/pkgs/development/libraries/rocksdb/cmake-private-third-party.diff b/pkgs/development/libraries/rocksdb/cmake-private-third-party.diff
new file mode 100644
index 00000000000..9572a40026e
--- /dev/null
+++ b/pkgs/development/libraries/rocksdb/cmake-private-third-party.diff
@@ -0,0 +1,19 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 302575cb7..6276972ef 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -839,12 +839,12 @@ else()
+ endif()
+ 
+ add_library(${ROCKSDB_STATIC_LIB} STATIC ${SOURCES})
+-target_link_libraries(${ROCKSDB_STATIC_LIB}
++target_link_libraries(${ROCKSDB_STATIC_LIB} PRIVATE
+   ${THIRDPARTY_LIBS} ${SYSTEM_LIBS})
+ 
+ if(ROCKSDB_BUILD_SHARED)
+   add_library(${ROCKSDB_SHARED_LIB} SHARED ${SOURCES})
+-  target_link_libraries(${ROCKSDB_SHARED_LIB}
++  target_link_libraries(${ROCKSDB_SHARED_LIB} PRIVATE
+     ${THIRDPARTY_LIBS} ${SYSTEM_LIBS})
+ 
+   if(WIN32)
diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index fcf2190672d..17dad514d4c 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "1f2wqb6px812ijcivq3rsknqgkv01wblc6sd8wavhrw8qljgr3s1";
   };
 
+  # Without this change private dependencies are exported.
+  # Can be removed after the next release.
+  patches = [
+    ./cmake-private-third-party.diff
+  ];
+
   nativeBuildInputs = [ cmake ninja ];
   propagatedBuildInputs = [ bzip2 lz4 snappy zlib zstd ];
 
```
