From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: Device select Vulkan layer appears to be missing
Date: Thu, 24 Mar 2022 19:59:54 +0000
Message-ID: <165616.c1078088908@nixpkgs.nixlore.dev>
In-Reply-To: <165616@nixpkgs.nixlore.dev>
References: <165616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165616#issuecomment-1078088908
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for convenience here's my `configuration.nix` file so you can see what I had: https://github.com/Ashe/dotfiles/blob/c06cdaaebec0666c0cfc74c6d94dda61616f27d0/system/configuration.nix

As for `vulkaninfo` I get this error:
```
~
❯ nix-shell -p vulkan-tools.out --run vulkaninfo
ERROR: [Loader Message] Code 0 : /nix/store/s88zdqxzw3x3ppxrz1n8b2qpaniz36v4-mesa-21.3.7-drivers/lib/libvulkan_intel.so: undefined symbol: wl_proxy_marshal_flags
ERROR: [Loader Message] Code 0 : /nix/store/s88zdqxzw3x3ppxrz1n8b2qpaniz36v4-mesa-21.3.7-drivers/lib/libvulkan_radeon.so: undefined symbol: wl_proxy_marshal_flags
ERROR: [Loader Message] Code 0 : /nix/store/s88zdqxzw3x3ppxrz1n8b2qpaniz36v4-mesa-21.3.7-drivers/lib/libvulkan_lvp.so: undefined symbol: wl_proxy_marshal_flags
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/vulkaninfo.h:687:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
```

Prior to the comment I linked, it was pointed out that I was using `amdvlk` and not `radv` and so I switched. I read the manual and saw that 

> Adding the amdvlk package to [hardware.opengl.extraPackages](https://nixos.org/manual/nixos/unstable/options.html#opt-hardware.opengl.extraPackages) makes `amdvlk` the default driver and hides `radv` and `lavapipe` from the device list

and so I figured removing `amdvlk` from my configuration would tell my system to use `radv` instead, but it seems that that also means that I'm opening myself up to using `lavapipe` as well, have I done something wrong?
