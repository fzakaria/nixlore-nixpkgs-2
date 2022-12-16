From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools-lunarg: fix CMake include path
Date: Fri, 16 Dec 2022 13:25:09 +0000
Message-ID: <206364.rc1050758096@nixpkgs.nixlore.dev>
In-Reply-To: <206364.patch.af2f4acd8f03@nixpkgs.nixlore.dev>
References: <206364@nixpkgs.nixlore.dev> <206364.patch.af2f4acd8f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206364#discussion_r1050758096
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools-lunarg/gtest.patch b/pkgs/tools/graphics/vulkan-tools-lunarg/gtest.patch
> @@ -0,0 +1,34 @@
> [...]
> +--- a/external/googletest/googlemock/CMakeLists.txt
> ++++ b/external/googletest/googlemock/CMakeLists.txt
> +@@ -111,10 +111,10 @@ endif()
> + if (DEFINED CMAKE_VERSION AND NOT "${CMAKE_VERSION}" VERSION_LESS "2.8.11")
> +   target_include_directories(gmock SYSTEM INTERFACE
> +     "$<BUILD_INTERFACE:${gmock_build_include_dirs}>"
> +-    "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}>")
> ++    "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>")

How about using `CMAKE_INSTALL_FULL_INCLUDEDIR`, as it's more semantic?
