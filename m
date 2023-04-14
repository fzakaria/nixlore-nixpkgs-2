From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use vendored vulkan-headers to fix build
Date: Fri, 14 Apr 2023 18:47:44 +0000
Message-ID: <225985.c1509077475@nixpkgs.nixlore.dev>
In-Reply-To: <225985@nixpkgs.nixlore.dev>
References: <225985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225985#issuecomment-1509077475
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even pulling in `mangohud` from Master it continues to be broken. https://gitea.krutonium.ca/Krutonium/NixOS/src/commit/0f38cf9291786373703fe6b838b2dd3ffcc41bba/user/krutonium-hm-extras/packages.nix#L173-L177

```
error: builder for '/nix/store/v3hjcx3zkk0jafyrdrz4wl0yhziilahf-mangohud-0.6.8.drv' failed with exit code 1;
       last 10 log lines:
       >  2004 | extern "C" VK_LAYER_EXPORT VKAPI_ATTR PFN_vkVoidFunction VKAPI_CALL overlay_GetDeviceProcAddr(VkDevice dev,
       >       |            ^~~~~~~~~~~~~~~
       > ../src/vulkan.cpp:2018:12: error: 'VK_LAYER_EXPORT' does not name a type
       >  2018 | extern "C" VK_LAYER_EXPORT VKAPI_ATTR PFN_vkVoidFunction VKAPI_CALL overlay_GetInstanceProcAddr(VkInstance instance,
       >       |            ^~~~~~~~~~~~~~~
       > ../src/vulkan.cpp:1987:14: warning: 'void* find_ptr(const char*)' defined but not used [-Wunused-function]
       >  1987 | static void *find_ptr(const char *name)
       >       |              ^~~~~~~~
       > [33/66] Compiling C++ object src/libMangoHud.so.p/file_utils.cpp.o
       > ninja: build stopped: subcommand failed.
```
