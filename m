From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cmake: check if NIX_CC exists before using it
Date: Sun, 25 Sep 2022 20:54:57 +0000
Message-ID: <192943.patch.7bec82f49e00@nixpkgs.nixlore.dev>
In-Reply-To: <192943@nixpkgs.nixlore.dev>
References: <192943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192943/commits/7bec82f49e00b89a7f0c52e1a0c653138a2a77b1
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/cmake/001-search-path.diff | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cmake/001-search-path.diff b/pkgs/development/tools/build-managers/cmake/001-search-path.diff
index 607668b13155..0fd8e381186c 100644
--- a/pkgs/development/tools/build-managers/cmake/001-search-path.diff
+++ b/pkgs/development/tools/build-managers/cmake/001-search-path.diff
@@ -12,7 +12,7 @@ index b9381c3d7d..5e944640b5 100644
    # CMake install location
    "${_CMAKE_INSTALL_DIR}"
    )
-@@ -47,48 +44,48 @@ endif()
+@@ -47,48 +44,50 @@ endif()
  
  # Non "standard" but common install prefixes
  list(APPEND CMAKE_SYSTEM_PREFIX_PATH
@@ -22,14 +22,16 @@ index b9381c3d7d..5e944640b5 100644
    )
  
  # List common include file locations not under the common prefixes.
-+if(IS_DIRECTORY $ENV{NIX_CC}
-+  AND EXISTS $ENV{NIX_CC}/nix-support/orig-libc
-+  AND EXISTS $ENV{NIX_CC}/nix-support/orig-libc-dev)
-+  file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc" _nix_cmake_libc)
-+  file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc-dev" _nix_cmake_libc_dev)
-+else()
-+  set(_nix_cmake_libc @libc_lib@)
-+  set(_nix_cmake_libc_dev @libc_dev@)
++if(DEFINED ENV{NIX_CC})
++  if(IS_DIRECTORY $ENV{NIX_CC}
++    AND EXISTS $ENV{NIX_CC}/nix-support/orig-libc
++    AND EXISTS $ENV{NIX_CC}/nix-support/orig-libc-dev)
++    file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc" _nix_cmake_libc)
++    file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc-dev" _nix_cmake_libc_dev)
++  else()
++    set(_nix_cmake_libc @libc_lib@)
++    set(_nix_cmake_libc_dev @libc_dev@)
++  endif()
 +endif()
 +
  list(APPEND CMAKE_SYSTEM_INCLUDE_PATH
