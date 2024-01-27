From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Sat, 27 Jan 2024 20:45:24 +0000
Message-ID: <249553.c1913331083@nixpkgs.nixlore.dev>
In-Reply-To: <249553@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#issuecomment-1913331083
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see ofborg errors in the Linux and potentially Darwin platforms as well:

```
-- Found Vulkan: /nix/store/g31lfz8s2jy3jfqfggxr8f602s4n7nwa-vulkan-loader-1.3.275.0/lib/libvulkan.so (found version "1.3.275") found components: glslc missing components: glslangValidator
-- Kompute found
-- General purpose GPU compute framework built on Vulkan
-- =======================================================
--   KOMPUTE_OPT_LOG_LEVEL: Critical
--   KOMPUTE_OPT_USE_SPDLOG: OFF
--   KOMPUTE_OPT_DISABLE_VK_DEBUG_LAYERS: ON
--   KOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK: OFF
--   KOMPUTE_OPT_BUILD_SHADERS: OFF
--   KOMPUTE_OPT_USE_BUILT_IN_SPDLOG: ON
--   KOMPUTE_OPT_SPDLOG_ASYNC_MODE: OFF
--   KOMPUTE_OPT_USE_BUILT_IN_FMT: ON
--   KOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER: off
--   KOMPUTE_OPT_BUILT_IN_VULKAN_HEADER_TAG: v1.3.231
-- =======================================================
-- Ensuring the currently installed driver supports the Vulkan version requested by the Vulkan Header.
-- Found Vulkan Header version: 1.3.275
ERROR: [Loader Message] Code 0 : vkCreateInstance: Found no drivers!
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/./vulkaninfo.h:458:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
CMake Error at llama.cpp-mainline/kompute/cmake/check_vulkan_version.cmake:57 (message):
  Running vulkaninfo failed with return code 1.  Make sure you have
  'vulkan-tools' installed.  Result:
  ?
Call Stack (most recent call first):
  llama.cpp-mainline/kompute/CMakeLists.txt:132 (check_vulkan_version)
-- Configuring incomplete, errors occurred!
```

Please fix those.
