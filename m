From: "smufa" <smufa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hardware acceleration not working on chromium based browsers
Date: Mon, 14 Aug 2023 16:13:50 +0000
Message-ID: <249152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249152
X-GitHub-Login: smufa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hardware acceleration doesn't seem to be working on chromium based browsers. I'm using an nvidia gtx 1060 and have tried multiple nvidia drivers but it doesn't help (tried stable, beta, vulkan, vulkan_beta, legacy_470). The browsers I tried are ungoogled-chromium, google-chrome and brave

Edit: Tested with seperate computer with intel iGPU and it doesn't have this problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#ungoogled-chromium

### Expected behavior
chrome://gpu should look like this:
![image](https://github.com/NixOS/nixpkgs/assets/61389912/c04e0792-d3f1-4b03-9709-a0b49ad4a4f7)
but looks like this:
![image](https://github.com/NixOS/nixpkgs/assets/61389912/c16971bb-6d57-49bf-9514-fab6233aaabc)

### Additional context
The browsers print this to stdout:
```console
[18044:18044:0814/180808.944506:ERROR:chrome_browser_cloud_management_controller.cc(162)] Cloud management controller initialization aborted as CBCM is not enabled.
warning: queue 0x27940034b8d0 destroyed while proxies still attached:
  wl_registry@2 still attached
[18086:18086:0814/180809.076535:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[18086:18086:0814/180809.076680:ERROR:gbm_pixmap_wayland.cc(75)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[18086:18086:0814/180809.076990:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[18086:18086:0814/180809.077059:ERROR:gbm_pixmap_wayland.cc(75)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[18086:18086:0814/180809.077105:ERROR:shared_image_factory.cc(725)] CreateSharedImage: could not create backing.
[18086:18086:0814/180809.077177:ERROR:shared_image_factory.cc(579)] DestroySharedImage: Could not find shared image mailbox
[18086:18086:0814/180809.077362:ERROR:gpu_service_impl.cc(1008)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[18044:18044:0814/180809.084298:ERROR:gpu_process_host.cc(952)] GPU process exited unexpectedly: exit_code=8704
warning: queue 0x27940034b8d0 destroyed while proxies still attached:
  wl_registry@2 still attached
[18180:18180:0814/180809.156743:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[18180:18180:0814/180809.156832:ERROR:gbm_pixmap_wayland.cc(75)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[18180:18180:0814/180809.157000:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[18180:18180:0814/180809.157058:ERROR:gbm_pixmap_wayland.cc(75)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[18180:18180:0814/180809.157101:ERROR:shared_image_factory.cc(725)] CreateSharedImage: could not create backing.
[18180:18180:0814/180809.157152:ERROR:shared_image_factory.cc(579)] DestroySharedImage: Could not find shared image mailbox
[18180:18180:0814/180809.157250:ERROR:gpu_service_impl.cc(1008)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[18044:18044:0814/180809.164044:ERROR:gpu_process_host.cc(952)] GPU process exited unexpectedly: exit_code=8704
[18150:1:0814/180809.170403:ERROR:command_buffer_proxy_impl.cc(128)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
warning: queue 0x27940034b8d0 destroyed while proxies still attached:
  wl_registry@2 still attached
[18189:18189:0814/180809.235076:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[18189:18189:0814/180809.235147:ERROR:gbm_pixmap_wayland.cc(75)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[18189:18189:0814/180809.235288:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[18189:18189:0814/180809.235329:ERROR:gbm_pixmap_wayland.cc(75)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[18189:18189:0814/180809.235358:ERROR:shared_image_factory.cc(725)] CreateSharedImage: could not create backing.
[18189:18189:0814/180809.235389:ERROR:shared_image_factory.cc(579)] DestroySharedImage: Could not find shared image mailbox
[18189:18189:0814/180809.235462:ERROR:gpu_service_impl.cc(1008)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[18150:1:0814/180809.238016:ERROR:command_buffer_proxy_impl.cc(325)] GPU state invalid after WaitForGetOffsetInRange.
[18044:18044:0814/180809.239997:ERROR:gpu_process_host.cc(952)] GPU process exited unexpectedly: exit_code=8704
[18115:7:0814/180809.256945:ERROR:command_buffer_proxy_impl.cc(128)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
```

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-zen1, NixOS, 23.11 (Tapir), 23.11.20230810.ce5e4a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Might be connected to #244742, but none of the fixes seem to help so I'm not sure, also no graphical glitches.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249152
