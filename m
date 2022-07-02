From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu: Vulkan doesn't work if amdvlk is installed
Date: Sat, 02 Jul 2022 15:39:24 +0000
Message-ID: <179918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179918
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Every Vulkan application (even from nixpkgs) simply doesn't work.
For example:

wine (DXVK):
 ```
0114:err:vulkan:wine_vkCreateInstance Failed to load physical devices, res=5
```
dolphin-emu-beta:
```
VideoBackends/Vulkan/VulkanLoader.cpp:218 E[Video]: (EnumerateGPUs) vkEnumeratePhysicalDevices failed:  (5: VK_INCOMPLETE)
28:27:326 VideoBackends/Vulkan/VKMain.cpp:140 E[MASTER]: Warning: No Vulkan physical devices available.
```
Running `vulkaninfo` returns absolutely nothing: I have to manually CTRL+C to interrupt it.
`vkcube` works for some reason...

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have an AMD GPU (I guess) and be on nixos-unstable;
2. Import [this configuration](https://github.com/NixOS/nixos-hardware/blob/master/common/gpu/amd/default.nix);
3. Run a Vulkan application (except `vkcube`). You can try `vulkaninfo`.
4. It doesn't work!

### Expected behavior
It should work.

### Additional context
Latest build (that I tried) where I don't reproduce the problem is from June 24.
The first (that I tried) where I do reproduce the problem is from June 27.
I tried wiping `/etc` (because maybe there was some rogue configuration file doing something?) to no avail.
My GPU is an integrated Vega 6 (from a Ryzen 4500U).
Tested both RADV and AMDVLK (both don't work).

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.5-zen1, NixOS, 22.11 (Raccoon), 22.11pre388641.020c74014b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(<redacted>): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179918
