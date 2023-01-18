From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk: Failed to CreateInstance in ICD 0. Skipping ICD.
Date: Wed, 18 Jan 2023 15:42:24 +0000
Message-ID: <211408.c1387275337@nixpkgs.nixlore.dev>
In-Reply-To: <211408@nixpkgs.nixlore.dev>
References: <211408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211408#issuecomment-1387275337
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your prompt answer.

1. 
```console
$ vulkaninfo --summary
==========
VULKANINFO
==========

Vulkan Instance Version: 1.3.231


Instance Extensions: count = 20
-------------------------------
VK_EXT_acquire_drm_display             : extension revision 1
VK_EXT_acquire_xlib_display            : extension revision 1
VK_EXT_debug_report                    : extension revision 10
VK_EXT_debug_utils                     : extension revision 2
VK_EXT_direct_mode_display             : extension revision 1
VK_EXT_display_surface_counter         : extension revision 1
VK_KHR_device_group_creation           : extension revision 1
VK_KHR_display                         : extension revision 23
VK_KHR_external_fence_capabilities     : extension revision 1
VK_KHR_external_memory_capabilities    : extension revision 1
VK_KHR_external_semaphore_capabilities : extension revision 1
VK_KHR_get_display_properties2         : extension revision 1
VK_KHR_get_physical_device_properties2 : extension revision 2
VK_KHR_get_surface_capabilities2       : extension revision 1
VK_KHR_portability_enumeration         : extension revision 1
VK_KHR_surface                         : extension revision 25
VK_KHR_surface_protected_capabilities  : extension revision 1
VK_KHR_wayland_surface                 : extension revision 6
VK_KHR_xcb_surface                     : extension revision 6
VK_KHR_xlib_surface                    : extension revision 6

Instance Layers: count = 14
---------------------------
VK_LAYER_AMD_switchable_graphics_64 AMD switchable graphics layer 1.3.228  version 1
VK_LAYER_MANGOAPP_overlay           Mangoapp Layer                1.3.0    version 1
VK_LAYER_MANGOHUD_overlay           Vulkan Hud Overlay            1.3.0    version 1
VK_LAYER_MANGOHUD_overlay           Vulkan Hud Overlay            1.3.0    version 1
VK_LAYER_MESA_device_select         Linux device selection layer  1.3.211  version 1
VK_LAYER_MESA_overlay               Mesa Overlay layer            1.3.211  version 1
VK_LAYER_OBS_vkcapture_32           OBS Linux game capture        1.3.231  version 1
VK_LAYER_OBS_vkcapture_64           OBS Linux game capture        1.3.231  version 1
VK_LAYER_VALVE_steam_fossilize_32   Steam Pipeline Caching Layer  1.3.207  version 1
VK_LAYER_VALVE_steam_fossilize_64   Steam Pipeline Caching Layer  1.3.207  version 1
VK_LAYER_VALVE_steam_overlay_32     Steam Overlay Layer           1.3.207  version 1
VK_LAYER_VALVE_steam_overlay_64     Steam Overlay Layer           1.3.207  version 1
VK_LAYER_VKBASALT_post_processing   a post processing layer       1.3.223  version 1
VK_LAYER_VKBASALT_post_processing   a post processing layer       1.3.223  version 1

Devices:
========
GPU0:
	apiVersion         = 4206816 (1.3.224)
	driverVersion      = 92282884 (0x5802004)
	vendorID           = 0x1002
	deviceID           = 0x67df
	deviceType         = PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
	deviceName         = AMD Radeon RX 580 Series (RADV POLARIS10)
	driverID           = DRIVER_ID_MESA_RADV
	driverName         = radv
	driverInfo         = Mesa 22.2.4
	conformanceVersion = 1.2.7.1
	deviceUUID         = 00000000-0100-0000-0000-000000000000
	driverUUID         = 414d442d-4d45-5341-2d44-525600000000
GPU1:
	apiVersion         = 4206816 (1.3.224)
	driverVersion      = 92282884 (0x5802004)
	vendorID           = 0x1002
	deviceID           = 0x164e
	deviceType         = PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
	deviceName         = AMD Unknown (RADV GFX1036)
	driverID           = DRIVER_ID_MESA_RADV
	driverName         = radv
	driverInfo         = Mesa 22.2.4
	conformanceVersion = 1.3.0.0
	deviceUUID         = 00000000-0a00-0000-0000-000000000000
	driverUUID         = 414d442d-4d45-5341-2d44-525600000000
GPU2:
	apiVersion         = 4206816 (1.3.224)
	driverVersion      = 1 (0x0001)
	vendorID           = 0x10005
	deviceID           = 0x0000
	deviceType         = PHYSICAL_DEVICE_TYPE_CPU
	deviceName         = llvmpipe (LLVM 14.0.6, 256 bits)
	driverID           = DRIVER_ID_MESA_LLVMPIPE
	driverName         = llvmpipe
	driverInfo         = Mesa 22.2.4 (LLVM 14.0.6)
	conformanceVersion = 1.3.1.1
	deviceUUID         = 6d657361-3232-2e32-2e34-000000000000
	driverUUID         = 6c6c766d-7069-7065-5555-494400000000
```
2. I tried with and without `DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1`, doesn't make a difference
3. 
```console
$ env LD_DEBUG=libs VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json vulkaninfo
     80576:	find library=libdl.so.2 [0]; searching
     80576:	 search path=/etc/sane-libs/glibc-hwcaps/x86-64-v4:/etc/sane-libs/glibc-hwcaps/x86-64-v3:/etc/sane-libs/glibc-hwcaps/x86-64-v2:/etc/sane-libs/tls/x86_64/x86_64:/etc/sane-libs/tls/x86_64:/etc/sane-libs/tls/x86_64:/etc/sane-libs/tls:/etc/sane-libs/x86_64/x86_64:/etc/sane-libs/x86_64:/etc/sane-libs/x86_64:/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/glibc-hwcaps/x86-64-v4/libdl.so.2
     80576:	  trying file=/etc/sane-libs/glibc-hwcaps/x86-64-v3/libdl.so.2
     80576:	  trying file=/etc/sane-libs/glibc-hwcaps/x86-64-v2/libdl.so.2
     80576:	  trying file=/etc/sane-libs/tls/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/etc/sane-libs/tls/x86_64/libdl.so.2
     80576:	  trying file=/etc/sane-libs/tls/x86_64/libdl.so.2
     80576:	  trying file=/etc/sane-libs/tls/libdl.so.2
     80576:	  trying file=/etc/sane-libs/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/etc/sane-libs/x86_64/libdl.so.2
     80576:	  trying file=/etc/sane-libs/x86_64/libdl.so.2
     80576:	  trying file=/etc/sane-libs/libdl.so.2
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/glibc-hwcaps/x86-64-v4:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/glibc-hwcaps/x86-64-v3:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/glibc-hwcaps/x86-64-v2:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/tls/x86_64/x86_64:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/tls/x86_64:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/tls/x86_64:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/tls:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/x86_64/x86_64:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/x86_64:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/x86_64:/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/glibc-hwcaps/x86-64-v4:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/glibc-hwcaps/x86-64-v3:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/glibc-hwcaps/x86-64-v2:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/tls/x86_64/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/tls/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/tls/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/tls:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/x86_64/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/glibc-hwcaps/x86-64-v4:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/glibc-hwcaps/x86-64-v3:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/glibc-hwcaps/x86-64-v2:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/tls/x86_64/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/tls/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/tls/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/tls:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/x86_64/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/x86_64:/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/glibc-hwcaps/x86-64-v4:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/glibc-hwcaps/x86-64-v3:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/glibc-hwcaps/x86-64-v2:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/tls/x86_64/x86_64:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/tls/x86_64:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/tls/x86_64:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/tls:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/x86_64/x86_64:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/x86_64:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/x86_64:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/glibc-hwcaps/x86-64-v4:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/glibc-hwcaps/x86-64-v3:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/glibc-hwcaps/x86-64-v2:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/tls/x86_64/x86_64:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/tls/x86_64:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/tls/x86_64:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/tls:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/x86_64/x86_64:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/x86_64:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/x86_64:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/glibc-hwcaps/x86-64-v4:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/glibc-hwcaps/x86-64-v3:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/glibc-hwcaps/x86-64-v2:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/tls/x86_64/x86_64:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/tls/x86_64:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/tls/x86_64:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/tls:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/x86_64/x86_64:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/x86_64:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/x86_64:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/glibc-hwcaps/x86-64-v4/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/glibc-hwcaps/x86-64-v3/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/glibc-hwcaps/x86-64-v2/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/tls/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/tls/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/glibc-hwcaps/x86-64-v4/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/glibc-hwcaps/x86-64-v3/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/glibc-hwcaps/x86-64-v2/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/tls/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/tls/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/glibc-hwcaps/x86-64-v4/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/glibc-hwcaps/x86-64-v3/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/glibc-hwcaps/x86-64-v2/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/tls/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/tls/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/4akcqyy0lszfjybbi119gq96wi24k4bv-vulkan-tools-1.3.231.0/lib/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/glibc-hwcaps/x86-64-v4/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/glibc-hwcaps/x86-64-v3/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/glibc-hwcaps/x86-64-v2/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/tls/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/tls/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/glibc-hwcaps/x86-64-v4/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/glibc-hwcaps/x86-64-v3/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/glibc-hwcaps/x86-64-v2/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/tls/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/tls/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/glibc-hwcaps/x86-64-v4/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/glibc-hwcaps/x86-64-v3/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/glibc-hwcaps/x86-64-v2/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/tls/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/tls/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libdl.so.2
     80576:	 search path=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/glibc-hwcaps/x86-64-v4:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/glibc-hwcaps/x86-64-v3:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/glibc-hwcaps/x86-64-v2:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/tls/x86_64/x86_64:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/tls/x86_64:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/tls/x86_64:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/tls:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/x86_64/x86_64:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/x86_64:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/x86_64:/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib		(system search path)
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/glibc-hwcaps/x86-64-v4/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/glibc-hwcaps/x86-64-v3/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/glibc-hwcaps/x86-64-v2/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/tls/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/tls/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/tls/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/x86_64/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/x86_64/libdl.so.2
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libdl.so.2
     80576:	
     80576:	find library=libxcb.so.1 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libxcb.so.1
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libxcb.so.1
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libxcb.so.1
     80576:	
     80576:	find library=libX11.so.6 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libX11.so.6
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libX11.so.6
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libX11.so.6
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libX11.so.6
     80576:	
     80576:	find library=libwayland-client.so.0 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libwayland-client.so.0
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libwayland-client.so.0
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libwayland-client.so.0
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libwayland-client.so.0
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libwayland-client.so.0
     80576:	
     80576:	find library=libstdc++.so.6 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libstdc++.so.6
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libstdc++.so.6
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libstdc++.so.6
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libstdc++.so.6
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libstdc++.so.6
     80576:	 search path=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib		(system search path)
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libstdc++.so.6
     80576:	 search path=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/glibc-hwcaps/x86-64-v4:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/glibc-hwcaps/x86-64-v3:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/glibc-hwcaps/x86-64-v2:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/tls/x86_64/x86_64:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/tls/x86_64:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/tls/x86_64:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/tls:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/x86_64/x86_64:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/x86_64:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/x86_64:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/glibc-hwcaps/x86-64-v4/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/glibc-hwcaps/x86-64-v3/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/glibc-hwcaps/x86-64-v2/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/tls/x86_64/x86_64/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/tls/x86_64/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/tls/x86_64/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/tls/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/x86_64/x86_64/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/x86_64/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/x86_64/libstdc++.so.6
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6
     80576:	
     80576:	find library=libm.so.6 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libm.so.6
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libm.so.6
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libm.so.6
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libm.so.6
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libm.so.6
     80576:	 search path=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib		(system search path)
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libm.so.6
     80576:	
     80576:	find library=libgcc_s.so.1 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libgcc_s.so.1
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libgcc_s.so.1
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libgcc_s.so.1
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libgcc_s.so.1
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libgcc_s.so.1
     80576:	 search path=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib		(system search path)
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libgcc_s.so.1
     80576:	
     80576:	find library=libc.so.6 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libc.so.6
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libc.so.6
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libc.so.6
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libc.so.6
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libc.so.6
     80576:	 search path=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib		(system search path)
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6
     80576:	
     80576:	find library=libXau.so.6 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libXau.so.6
     80576:	 search path=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/glibc-hwcaps/x86-64-v4:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/glibc-hwcaps/x86-64-v3:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/glibc-hwcaps/x86-64-v2:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/tls/x86_64/x86_64:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/tls/x86_64:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/tls/x86_64:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/tls:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/x86_64/x86_64:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/x86_64:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/x86_64:/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v4:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v3:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v2:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib		(RUNPATH from file /nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libxcb.so.1)
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/glibc-hwcaps/x86-64-v4/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/glibc-hwcaps/x86-64-v3/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/glibc-hwcaps/x86-64-v2/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/tls/x86_64/x86_64/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/tls/x86_64/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/tls/x86_64/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/tls/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/x86_64/x86_64/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/x86_64/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/x86_64/libXau.so.6
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/libXau.so.6
     80576:	
     80576:	find library=libXdmcp.so.6 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libXdmcp.so.6
     80576:	 search path=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v4:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v3:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v2:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64:/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib(RUNPATH from file /nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libxcb.so.1)
     80576:	  trying file=/nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v4/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v3/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/glibc-hwcaps/x86-64-v2/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64/x86_64/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/x86_64/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/tls/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64/x86_64/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/x86_64/libXdmcp.so.6
     80576:	  trying file=/nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/libXdmcp.so.6
     80576:	
     80576:	find library=libffi.so.8 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libffi.so.8
     80576:	 search path=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/glibc-hwcaps/x86-64-v4:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/glibc-hwcaps/x86-64-v3:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/glibc-hwcaps/x86-64-v2:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/tls/x86_64/x86_64:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/tls/x86_64:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/tls/x86_64:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/tls:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/x86_64/x86_64:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/x86_64:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/x86_64:/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib		(RUNPATH from file /nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libwayland-client.so.0)
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/glibc-hwcaps/x86-64-v4/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/glibc-hwcaps/x86-64-v3/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/glibc-hwcaps/x86-64-v2/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/tls/x86_64/x86_64/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/tls/x86_64/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/tls/x86_64/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/tls/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/x86_64/x86_64/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/x86_64/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/x86_64/libffi.so.8
     80576:	  trying file=/nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/libffi.so.8
     80576:	
     80576:	
     80576:	calling init: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/ld-linux-x86-64.so.2
     80576:	
     80576:	
     80576:	calling init: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6
     80576:	
     80576:	
     80576:	calling init: /nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/libffi.so.8
     80576:	
     80576:	
     80576:	calling init: /nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/libXdmcp.so.6
     80576:	
     80576:	
     80576:	calling init: /nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/libXau.so.6
     80576:	
     80576:	
     80576:	calling init: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libgcc_s.so.1
     80576:	
     80576:	
     80576:	calling init: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libm.so.6
     80576:	
     80576:	
     80576:	calling init: /nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6
     80576:	
     80576:	
     80576:	calling init: /nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libwayland-client.so.0
     80576:	
     80576:	
     80576:	calling init: /nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libxcb.so.1
     80576:	
     80576:	
     80576:	calling init: /nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libX11.so.6
     80576:	
     80576:	
     80576:	calling init: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libdl.so.2
     80576:	
     80576:	
     80576:	initialize program: vulkaninfo
     80576:	
     80576:	
     80576:	transferring control: vulkaninfo
     80576:	
     80576:	find library=libvulkan.so [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libvulkan.so
     80576:	 search path=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libvulkan.so
     80576:	
     80576:	
     80576:	calling init: /nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libvulkan.so
     80576:	
     80576:	find library=libpthread.so.0 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libpthread.so.0
     80576:	 search path=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/glibc-hwcaps/x86-64-v4:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/glibc-hwcaps/x86-64-v3:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/glibc-hwcaps/x86-64-v2:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/tls/x86_64/x86_64:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/tls/x86_64:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/tls/x86_64:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/tls:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/x86_64/x86_64:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/x86_64:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/x86_64:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/glibc-hwcaps/x86-64-v4:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/glibc-hwcaps/x86-64-v3:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/glibc-hwcaps/x86-64-v2:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/tls/x86_64/x86_64:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/tls/x86_64:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/tls/x86_64:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/tls:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/x86_64/x86_64:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/x86_64:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/x86_64:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/glibc-hwcaps/x86-64-v4:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/glibc-hwcaps/x86-64-v3:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/glibc-hwcaps/x86-64-v2:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/tls/x86_64/x86_64:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/tls/x86_64:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/tls/x86_64:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/tls:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/x86_64/x86_64:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/x86_64:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/x86_64:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib		(RUNPATH from file /nix/store/qdg1dsmw852z3cz1n4db3yg5llcjq8gd-amdvlk-2022.Q3.5/lib/amdvlk64.so)
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/glibc-hwcaps/x86-64-v4/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/tls/x86_64/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/tls/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/tls/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/tls/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/x86_64/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/glibc-hwcaps/x86-64-v4/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/tls/x86_64/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/tls/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/tls/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/tls/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/x86_64/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/libpthread.so.0
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libpthread.so.0
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libpthread.so.0
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/glibc-hwcaps/x86-64-v4/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/tls/x86_64/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/tls/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/tls/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/tls/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/x86_64/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/x86_64/libpthread.so.0
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/libpthread.so.0
     80576:	 search cache=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/etc/ld.so.cache
     80576:	 search path=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib		(system search path)
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libpthread.so.0
     80576:	
     80576:	find library=librt.so.1 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/librt.so.1
     80576:	 search path=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib		(RUNPATH from file /nix/store/qdg1dsmw852z3cz1n4db3yg5llcjq8gd-amdvlk-2022.Q3.5/lib/amdvlk64.so)
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/librt.so.1
     80576:	  trying file=/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib/librt.so.1
     80576:	  trying file=/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/librt.so.1
     80576:	  trying file=/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/librt.so.1
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/librt.so.1
     80576:	  trying file=/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib/librt.so.1
     80576:	 search cache=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/etc/ld.so.cache
     80576:	 search path=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib		(system search path)
     80576:	  trying file=/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/librt.so.1
     80576:	
     80576:	
     80576:	calling init: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/librt.so.1
     80576:	
     80576:	
     80576:	calling init: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libpthread.so.0
     80576:	
     80576:	
     80576:	calling init: /nix/store/qdg1dsmw852z3cz1n4db3yg5llcjq8gd-amdvlk-2022.Q3.5/lib/amdvlk64.so
     80576:	
     80576:	/nix/store/qdg1dsmw852z3cz1n4db3yg5llcjq8gd-amdvlk-2022.Q3.5/lib/amdvlk64.so: error: symbol lookup error: undefined symbol: vkNegotiateLoaderLayerInterfaceVersion (fatal)
     80576:	find library=libxcb-dri3.so.0 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libxcb-dri3.so.0
     80576:	 search path=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libxcb-dri3.so.0
     80576:	
     80576:	find library=libdrm.so.2 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libdrm.so.2
     80576:	 search path=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib:/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib		(RUNPATH from file vulkaninfo)
     80576:	  trying file=/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libdrm.so.2
     80576:	  trying file=/nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libdrm.so.2
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm.so.2
     80576:	
     80576:	
     80576:	calling init: /nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm.so.2
     80576:	
     80576:	
     80576:	calling init: /nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libxcb-dri3.so.0
     80576:	
     80576:	
     80576:	calling init: /nix/store/96b1b3riisb4n272k36b2npa5qyffrr6-mesa-22.2.4-drivers/lib/libVkLayer_MESA_device_select.so
     80576:	
     80576:	find library=libdrm_amdgpu.so.1 [0]; searching
     80576:	 search path=/etc/sane-libs		(LD_LIBRARY_PATH)
     80576:	  trying file=/etc/sane-libs/libdrm_amdgpu.so.1
     80576:	 search path=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib:/nix/store/bprhh8afhvz27b051y8j451fyp6mkk38-openssl-3.0.7/lib:/nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib:/nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib:/nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib:/nix/store/as9fpd8hqz20pbwmbnxlz4dii4xcdk5b-libxshmfence-1.3/lib		(RUNPATH from file /nix/store/qdg1dsmw852z3cz1n4db3yg5llcjq8gd-amdvlk-2022.Q3.5/lib/amdvlk64.so)
     80576:	  trying file=/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1
     80576:	
     80576:	
     80576:	calling init: /nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1
     80576:	
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_create_sem (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_signal_sem (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_wait_sem (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_export_sem (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_import_sem (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_destroy_sem (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_create_bo_from_phys_mem (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_bo_remap_secure (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_query_private_aperture (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_query_shared_aperture (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_bo_get_phys_address (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_reserved_vmid (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_unreserved_vmid (fatal)
     80576:	/nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1: error: symbol lookup error: undefined symbol: amdgpu_cs_ctx_create3 (fatal)
     80576:	
     80576:	calling fini: /nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm_amdgpu.so.1 [0]
     80576:	
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Failed to CreateInstance in ICD 0.  Skipping ICD.
ERROR: [Loader Message] Code 0 : terminator_CreateInstance: Found no drivers!
     80576:	
     80576:	calling fini: /nix/store/96b1b3riisb4n272k36b2npa5qyffrr6-mesa-22.2.4-drivers/lib/libVkLayer_MESA_device_select.so [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libxcb-dri3.so.0 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/mv3diqd7c5bbm008jcqwkg2yx36xwbcp-libdrm-2.4.113/lib/libdrm.so.2 [0]
     80576:	
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/vulkaninfo.h:672:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
     80576:	
     80576:	calling fini: vulkaninfo [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/wfpvrva02p4yyqgg4js8sl0a2k16ciki-libX11-1.8.1/lib/libX11.so.6 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/08sc12qbnsvd64hgm45wwc8gbnddmvic-libxcb-1.14/lib/libxcb.so.1 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/2jm9hhdsqqy6d33q2r5ghvk2cbhnxwcv-wayland-1.21.0/lib/libwayland-client.so.0 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/af5hpvap0jh6bfz1x27afwyvx5fi6kms-libXau-1.0.9/lib/libXau.so.6 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/6ca8pbriyql7xgvw14rafrh9kxs9v4qz-libXdmcp-1.1.3/lib/libXdmcp.so.6 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/fmyln3w1g62jfyqg5ibkj149hd523h2x-libffi-3.4.4/lib/libffi.so.8 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/a9i3jqv7279hh1wzgkngf9q1hm6c976z-vulkan-loader-1.3.231.0/lib/libvulkan.so [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/qdg1dsmw852z3cz1n4db3yg5llcjq8gd-amdvlk-2022.Q3.5/lib/amdvlk64.so [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libgcc_s.so.1 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libm.so.6 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libdl.so.2 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libpthread.so.0 [0]
     80576:	
     80576:	
     80576:	calling fini: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/librt.so.1 [0]
     80576:	
```
