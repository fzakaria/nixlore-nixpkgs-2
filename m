From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: 1.4.0 -> 2.1.0
Date: Fri, 01 Sep 2023 08:00:00 +0000
Message-ID: <220579.c1702335500@nixpkgs.nixlore.dev>
In-Reply-To: <220579@nixpkgs.nixlore.dev>
References: <220579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220579#issuecomment-1702335500
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably include update of python package since it is built from the same `src`. The following `./use-nixpkgs-pybind11.patch` applies fine on x86_64-linux for me, resulting in successful build:
```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 5b2a415..ac43a98 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -18,13 +18,12 @@ if (NOT hasParent)
     set(BUILD_DEPENDENCIES "AUTO")
     if(EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/core)
         add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/core ZXing EXCLUDE_FROM_ALL)
-        include(${CMAKE_CURRENT_SOURCE_DIR}/zxing.cmake)
     else()
         message(FATAL_ERROR "Unable to locate zxing source code")
     endif()
 endif()
 
-zxing_add_package(pybind11 pybind11 ${pybind11_git_repo} ${pybind11_git_rev})
+find_package(pybind11 CONFIG)
 
 # build the python module
 pybind11_add_module(zxingcpp zxing.cpp)

```
