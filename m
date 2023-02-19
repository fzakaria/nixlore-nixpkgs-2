From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Sun, 19 Feb 2023 10:21:54 +0000
Message-ID: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
SteamVR has the capability to use asynchronous reprojection to increase the perceived frame rate in VR applications.
To achieve this, it needs to request a VkDevice with a high priority queue.
AMDGPU requires applications to have the `CAP_SYS_NICE` capability [[1]], which is usually requested when starting SteamVR for the first time.
Making sure that `~/.steam/steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher` has the necessary capability:
```
$ getcap ~/.steam/steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher
/home/scrumplex/.steam/steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher cap_sys_nice=eip
```
But SteamVR still fails to acquire a high-priority queue and disables asynchronous reprojection.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install SteamVR
2. Make sure `vrcompositor-launcher` has `CAP_SYS_NICE`: `setcap getcap ~/.steam/steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher ~/.steam/steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher`
4. Start SteamVR

### Expected behavior
SteamVR is able to acquire a high priority queue and continues to use async reprojection.

### Logs
vrcompositor.log:
```
Fri Feb 03 2023 11:18:22.618439 - Attempting to enable async support...
Fri Feb 03 2023 11:18:22.618446 - Enabling async support!
Fri Feb 03 2023 11:18:22.618708 - Insufficient permission to create high priority queue.
Fri Feb 03 2023 11:18:22.618720 - Failed to create VkDevice with high priority queue.
Fri Feb 03 2023 11:18:22.618729 - Disabling async support and retrying.
```
### Additional context
My hardware supports this feature, as I have been using SteamVR with async reprojection on Arch Linux before.

### Notify maintainers

@mkg20001 @jagajaga

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12-zen1, NixOS, 23.05 (Stoat), 23.05.20230218.5f4e07d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(scrumplex): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
[1]: https://github.com/torvalds/linux/blob/925cf0457d7e62ce08878ffb789189ac08ca8677/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c#L94-L111

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217119
