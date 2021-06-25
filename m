From: "isti115" <isti115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to enable OpenCL with AMD Radeon VII
Date: Fri, 25 Jun 2021 08:10:11 +0000
Message-ID: <128078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128078
X-GitHub-Login: isti115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Sorry if this is not a good quality report, this is my first issue here, but I have been struggling with this for several days now and have ran out of ideas that I could try myself. (Previously under Arch I had Blender and DaVinci Resolve running on this card as well, these applications are basically my only remaining problem with my otherwise excellent NixOS experience and I see in another issue that Resolve is currently being worked on.)

I have tried several methods for enabling the OpenCL capabilities of my AMD Radeon VII under NixOS, but Blender does not see the device and `clinfo` gives an error as well:

```
HSA Error:  Incompatible kernel and userspace, Device 66af disabled. Upgrade amdgpu.
Number of platforms                               1
  Platform Name                                   AMD Accelerated Parallel Processing
  Platform Vendor                                 Advanced Micro Devices, Inc.
  Platform Version                                OpenCL 2.0 AMD-APP (3241.0)
  Platform Profile                                FULL_PROFILE
  Platform Extensions                             cl_khr_icd cl_amd_event_callback
  Platform Extensions function suffix             AMD

  Platform Name                                   AMD Accelerated Parallel Processing
Number of devices                                 0

NULL platform behavior
  clGetPlatformInfo(NULL, CL_PLATFORM_NAME, ...)  AMD Accelerated Parallel Processing
  clGetDeviceIDs(NULL, CL_DEVICE_TYPE_ALL, ...)   No devices found in platform [AMD Accelerated Parallel Processing?]
  clCreateContext(NULL, ...) [default]            No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_DEFAULT)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_CPU)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_GPU)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_ACCELERATOR)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_CUSTOM)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_ALL)  No devices found in platform

ICD loader properties
  ICD loader Name                                 OpenCL ICD Loader
  ICD loader Vendor                               OCL Icd free software
  ICD loader Version                              2.2.10
  ICD loader Profile                              OpenCL 2.1 
```

I now refer to the official wiki, since I would consider that to be authoritative:
https://nixos.wiki/wiki/AMD_GPU#OpenCL
but I have also experimented with this:
https://github.com/nixos-rocm/nixos-rocm

**To Reproduce**
Steps to reproduce the behavior:
1. Have a Radeon VII
2. Put the following into your `/etc/nixos/hardware-configuration.nix`:
```
  hardware.opengl.extraPackages = with pkgs; [
    rocm-opencl-icd
    rocm-opencl-runtime
  ];
```
3. Rebuild, switch and reboot
4a. Run `blender` and see that no OpenCL devices are available
4b. Run `clinfo` and see the error

**Expected behavior**
The Radeon VII card should show up as an OpenCL compute device in Blender.

**Additional context**
I have already tried running the 5.4 kernel as well, which would be officially supported as far as I can tell, but that didn't improve the situation.

**Notify maintainers**
@siraben @danieldk 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.12, NixOS, 21.11pre297476.1905f5f2e55 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre297476.1905f5f2e55, nixpkgs-21.11pre297712.c6a049a3d32"`
 - channels(isti): `"nixos-21.11pre297476.1905f5f2e55, nixpkgs-21.11pre297712.c6a049a3d32"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128078
