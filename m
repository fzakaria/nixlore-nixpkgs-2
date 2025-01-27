From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monado: Using Monado and SteamVR
Date: Mon, 27 Jan 2025 11:49:13 +0000
Message-ID: <258196.c2615546562@nixpkgs.nixlore.dev>
In-Reply-To: <258196@nixpkgs.nixlore.dev>
References: <258196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258196#issuecomment-2615546562
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> VIT_SYSTEM_LIBRARY_PATH = "${pkgs.basalt-monado}/lib/libbasalt.so";
> ```

I had a similar problem (`libbasalt.so` was missing). This is a bug that needs to be fixed and also the wiki needs to be fixed.

I have confirmed that DeoVR can be started in WMR after making that change to the config (and adding OpenComposite config and setting `env PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/monado_comp_ipc %command%` in steam config). However, if I do not follow the order of booting the headset and then running monado-service, I get the following error and have to logout and then login.

```shell
 INFO [compositor_init_window_pre_vulkan] Selected NVIDIA Direct-Mode backend!
 INFO [create_device] Created device and COMPUTE queue with QUEUE_GLOBAL_PRIORITY_REALTIME.
 INFO [vk_print_device_info] Device info:
	name: NVIDIA GeForce RTX 4070 SUPER
	vendor: 0x10de
	product: 0x2783
	deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
	apiVersion: 1.3.289
	driverVersion: 0x8d534000
 INFO [vk_print_features_info] Features:
	timestamp_compute_and_graphics: true
	timestamp_period: 1.000000
	timestamp_valid_bits: 64
	timeline_semaphore: true
 INFO [vk_print_external_handles_info] Supported images:
	VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT:
		color import=true export=true
		depth import=true export=true
 INFO [vk_print_external_handles_info] Supported fences:
	VK_EXTERNAL_FENCE_HANDLE_TYPE_SYNC_FD_BIT: true
	VK_EXTERNAL_FENCE_HANDLE_TYPE_OPAQUE_FD_BIT: true
 INFO [vk_print_external_handles_info] Supported semaphores:
	VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(binary): true
	VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(binary): true
	VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(timeline): false
	VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(timeline): true
 INFO [comp_target_swapchain_override_extents] Target 'direct' overrides compositor extents with (2880x1440) was (0x0 false)
ERROR [comp_window_direct_acquire_xlib_display] vkAcquireXlibDisplayEXT: VK_ERROR_UNKNOWN (0x0000556092dc33d0)
ERROR [compositor_init_swapchain] Window init_swapchain failed!
ERROR [comp_main_create_system_compositor] Failed to init compositor 0x556091a67690
Finished VIOFilter 
Finished state_consumer
Segmentation fault (コアダンプ)
```
