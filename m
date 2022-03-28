From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Veloren Vulkan launch error
Date: Mon, 28 Mar 2022 15:43:21 +0000
Message-ID: <166101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166101
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've installed Airshipper and all the Vulkan stuff to play Veloren. However when I click *Play* on Airshipper to launch Veloren it doesn't work. **vkcube does work though**. Here are the logs:
```
[2m2022-03-28T15:16:12.933326Z[0m [32m INFO[0m [2mveloren_common_frontend[0m[2m:[0m Setup terminal and file logging. [3mpath[0m[2m=[0m"/home/papojari/.local/share/airshipper/profiles/default/userdata/voxygen/logs" [3mfile[0m[2m=[0m"2022-03-28_voxygen.log"
[2m2022-03-28T15:16:12.933336Z[0m [32m INFO[0m [2mveloren_voxygen[0m[2m:[0m Using userdata dir at: /home/papojari/.local/share/airshipper/profiles/default/userdata
[2m2022-03-28T15:16:12.933338Z[0m [32m INFO[0m [2mveloren_voxygen[0m[2m:[0m Using config dir at: /home/papojari/.local/share/airshipper/profiles/default/userdata/voxygen
[2m2022-03-28T15:16:12.955918Z[0m [32m INFO[0m [2mveloren_common_assets[0m[2m:[0m Assets found path=/home/papojari/.local/share/airshipper/profiles/default/assets
[2m2022-03-28T15:16:12.989546Z[0m [32m INFO[0m [2mwinit::platform_impl::platform::x11::window[0m[2m:[0m Guessed window scale factor: 1    
[2m2022-03-28T15:16:13.000075Z[0m [32m INFO[0m [2mgfx_backend_vulkan[0m[2m:[0m Unable to find extension: VK_KHR_surface    
[2m2022-03-28T15:16:13.000081Z[0m [32m INFO[0m [2mgfx_backend_vulkan[0m[2m:[0m Unable to find extension: VK_KHR_xlib_surface    
[2m2022-03-28T15:16:13.000084Z[0m [32m INFO[0m [2mgfx_backend_vulkan[0m[2m:[0m Unable to find extension: VK_KHR_xcb_surface    
[2m2022-03-28T15:16:13.000086Z[0m [32m INFO[0m [2mgfx_backend_vulkan[0m[2m:[0m Unable to find extension: VK_KHR_wayland_surface    
[2m2022-03-28T15:16:13.000088Z[0m [32m INFO[0m [2mgfx_backend_vulkan[0m[2m:[0m Unable to find extension: VK_KHR_get_physical_device_properties2    
[2m2022-03-28T15:16:13.002397Z[0m [33m WARN[0m [2mgfx_backend_vulkan[0m[2m:[0m Unable to create Vulkan instance: VkError(ERROR_INCOMPATIBLE_DRIVER)    
[2m2022-03-28T15:16:13.002489Z[0m [32m INFO[0m [2mwgpu_core::hub[0m[2m:[0m Dropping Global    
[2m2022-03-28T15:16:13.092676Z[0m [31mERROR[0m [2mveloren_voxygen[0m[2m:[0m VOXYGEN HAS PANICKED

A critical error has occurred and Voxygen has been forced to terminate in an unusual manner. Details about the error can be found below.

> What should I do?

We need your help to fix this! You can help by contacting us and reporting this problem. To do this, open an issue on the Veloren issue tracker:

https://www.gitlab.com/veloren/veloren/issues/new

If you're on the Veloren community Discord server, we'd be grateful if you could also post a message in the #support channel.
            
> What should I include?

The error information below will be useful in finding and fixing the problem. Please include as much information about your setup and the events that led up to the panic as possible.
            
Voxygen has logged information about the problem (including this message) to the file /home/papojari/.local/share/airshipper/profiles/default/userdata/voxygen/logs/2022-03-28_voxygen.log. Please include the contents of this file in your bug report.
            
> Error information

The information below is intended for developers and testers.

Panic Payload: "Failed to select a rendering backend! No compatible backends were found. We currently support vulkan, metal, dx12, and dx11. Installing or updating vulkan drivers may resolve this issue. If the issue persists, please include the operating system and GPU details in your bug report to help us identify the cause."
PanicInfo: panicked at 'Failed to select a rendering backend! No compatible backends were found. We currently support vulkan, metal, dx12, and dx11. Installing or updating vulkan drivers may resolve this issue. If the issue persists, please include the operating system and GPU details in your bug report to help us identify the cause.', voxygen/src/main.rs:255:13
Game version: c23e96f9 [2022-03-21]

Backtrace:
   0: veloren_voxygen::main::{{closure}}
             at /builds/veloren/veloren/voxygen/src/main.rs:136:13
   1: std::panicking::rust_panic_with_hook
             at /rustc/91a0600a5c22b9d159e3c57526af83e71d1120f8/library/std/src/panicking.rs:610:17
   2: std::panicking::begin_panic_handler::{{closure}}
   3: std::sys_common::backtrace::__rust_end_short_backtrace
             at /rustc/91a0600a5c22b9d159e3c57526af83e71d1120f8/library/std/src/sys_common/backtrace.rs:139:18
   4: rust_begin_unwind
             at /rustc/91a0600a5c22b9d159e3c57526af83e71d1120f8/library/std/src/panicking.rs:498:5
   5: core::panicking::panic_fmt
             at /rustc/91a0600a5c22b9d159e3c57526af83e71d1120f8/library/core/src/panicking.rs:107:14
   6: veloren_voxygen::main
             at /builds/veloren/veloren/voxygen/src/main.rs:255:13
   7: core::ops::function::FnOnce::call_once
             at /rustc/91a0600a5c22b9d159e3c57526af83e71d1120f8/library/core/src/ops/function.rs:227:5
      std::sys_common::backtrace::__rust_begin_short_backtrace
             at /rustc/91a0600a5c22b9d159e3c57526af83e71d1120f8/library/std/src/sys_common/backtrace.rs:123:18
   8: main
   9: __libc_start_main
  10: _start
  ```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Airshipper with Nix
2. Start Airshipper
3. Click on *Play*

### Expected behavior
Airshipper should launch Veloren.

### Additional context
My system is running on a AMD R9 280X graphics card which doesn't use the amdgpu driver by default which has vulkan support, but instead uses the radeon driver which doesn't have vulkan support. My system is using the amdgpu driver though.

### Notify maintainers
@yusdacra 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[papojari@Mothership:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.103, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(papojari): `"nixos-22.05pre360796.73ad5f9e147"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166101
