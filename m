From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia-x11: 495.46 -> 520.56.06
Date: Thu, 13 Oct 2022 13:25:15 +0000
Message-ID: <195778.c1277611103@nixpkgs.nixlore.dev>
In-Reply-To: <195778@nixpkgs.nixlore.dev>
References: <195778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195778#issuecomment-1277611103
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release highlights since 515.76:

- Implemented support for over-the-air updates in the Proton and Wine NVIDIA NGX build. This feature is disabled by default and can be enabled by setting the “PROTON_ENABLE_NGX_UPDATER” environment variable to a value of “1”.
- Updated the Vulkan driver so that the following extensions no longer depend on nvidia-uvm.ko being loaded at runtime:
  - VK_KHR_acceleration_structure
  - VK_KHR_deferred_host_operations
  - VK_KHR_ray_query
  - VK_KHR_ray_tracing_pipeline
  - VK_NV_cuda_kernel_launch
  - VK_NV_ray_tracing
  - VK_NV_ray_tracing_motion_blur
  - VK_NVX_binary_import
  - VK_NVX_image_view_handle
- Updated nvidia-installer to allow use of the “–add-this-kernel” feature by non-root users.
- Updated nvidia-installer to display a more accurate progress bar when building the kernel modules.
- Updated nvidia-installer to display a warning message if a Vulkan ICD loader is not detected.
- Reworked nvidia-installer’s support for DKMS: the kernel modules will now be optionally registered with DKMS after the installer has already built and installed them on its own. nvidia-installer will now register the kernel modules with DKMS by default when the dkms(8) utility is detected on the system.
- Fixed a bug in the Vulkan driver which could lead to corruption in geometry and tessellation control shaders.
- Added a new CUDA Debugger implementation for Pascal and newer architectures as a part of the driver package: libcudadebugger.so (previously released separately as “CUDA GDB Developer Preview”).
- Fixed a regression in 515.76 that caused blank screens and hangs when starting an X server on RTX 30 series GPUs in some configurations where the boot display is connected via HDMI.
- Fixed a bug where Marvel’s Spider-Man Remastered would sometimes crash with Xid 13 errors on Turing and later.

Looks like `libcudadebugger.so` needs to be installed next to `libcuda.so`
