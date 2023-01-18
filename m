From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdvlk: Failed to CreateInstance in ICD 0. Skipping ICD.
Date: Wed, 18 Jan 2023 14:55:47 +0000
Message-ID: <211408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211408
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The AMDVLK driver cannot be loaded on NixOS 22.11, while RADV works fine.

If I try to run `env VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json vulkaninfo` I get this message:
```
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Failed to CreateInstance in ICD 0.  Skipping ICD.
ERROR: [Loader Message] Code 0 : terminator_CreateInstance: Found no drivers!
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/vulkaninfo.h:672:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. install AMDVLK vulkan driver with the configuration from https://nixos.wiki/wiki/AMD_GPU#Vulkan
2. run `env VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json vulkaninfo`
3. get error message and AMDVLK can't be used

### Expected behavior
AMDVLK should work fine.

### Notify maintainers

@Flakebi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 22.11 (Raccoon), 22.11.1629.2f9fd351ec3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(elia): `"home-manager-22.05.tar.gz, release-22.11.tar.gz-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211408
