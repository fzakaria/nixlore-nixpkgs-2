From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Sun, 18 Feb 2024 21:59:24 +0000
Message-ID: <249553.c1951457808@nixpkgs.nixlore.dev>
In-Reply-To: <249553@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#issuecomment-1951457808
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see ofborg errors in the Linux and potentially Darwin platforms as well:
> 
> ```
> -- Found Vulkan: /nix/store/g31lfz8s2jy3jfqfggxr8f602s4n7nwa-vulkan-loader-1.3.275.0/lib/libvulkan.so (found version "1.3.275") found components: glslc missing components: glslangValidator
> -- Kompute found
> -- General purpose GPU compute framework built on Vulkan
> -- =======================================================
> --   KOMPUTE_OPT_LOG_LEVEL: Critical
> --   KOMPUTE_OPT_USE_SPDLOG: OFF
> --   KOMPUTE_OPT_DISABLE_VK_DEBUG_LAYERS: ON
> --   KOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK: OFF
> --   KOMPUTE_OPT_BUILD_SHADERS: OFF
> --   KOMPUTE_OPT_USE_BUILT_IN_SPDLOG: ON
> --   KOMPUTE_OPT_SPDLOG_ASYNC_MODE: OFF
> --   KOMPUTE_OPT_USE_BUILT_IN_FMT: ON
> --   KOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER: off
> --   KOMPUTE_OPT_BUILT_IN_VULKAN_HEADER_TAG: v1.3.231
> -- =======================================================
> -- Ensuring the currently installed driver supports the Vulkan version requested by the Vulkan Header.
> -- Found Vulkan Header version: 1.3.275
> ERROR: [Loader Message] Code 0 : vkCreateInstance: Found no drivers!
> Cannot create Vulkan instance.
> This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
> ERROR at /build/source/vulkaninfo/./vulkaninfo.h:458:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
> CMake Error at llama.cpp-mainline/kompute/cmake/check_vulkan_version.cmake:57 (message):
>   Running vulkaninfo failed with return code 1.  Make sure you have
>   'vulkan-tools' installed.  Result:
>   ?
> Call Stack (most recent call first):
>   llama.cpp-mainline/kompute/CMakeLists.txt:132 (check_vulkan_version)
> -- Configuring incomplete, errors occurred!
> ```
> 
> Please fix those.

@bbigras ,

I can reproduce the same issue locally.

I was able to bypass it by taking some changes from #285719:

```diff
diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
index d8839e2a6712..2f32e7f38b42 100644
--- a/pkgs/development/python-modules/gpt4all/default.nix
+++ b/pkgs/development/python-modules/gpt4all/default.nix
@@ -11,6 +11,7 @@
 , vulkan-headers
 , vulkan-loader
 , vulkan-tools
+, fmt
 }:
 
 let
@@ -33,6 +34,7 @@ let
     ];
 
     buildInputs = [
+      fmt
       shaderc
       vulkan-headers
       vulkan-loader
@@ -40,7 +42,9 @@ let
     ];
 
     cmakeFlags = [
-      "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=off"
+      "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=OFF"
+      "-DKOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK=ON"
+      "-DKOMPUTE_OPT_USE_BUILT_IN_FMT=OFF"
     ];
 
     installPhase = ''
```

But to me it seems that there is an overlap between the newly merged `gpt4all-chat` and this PR.
