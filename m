From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geekbench5 --compute opencl fails
Date: Sun, 09 Aug 2020 01:59:22 +0000
Message-ID: <94982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94982
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
it looks like a bug in their code, so probably upstream has to fix it

i have sent them an e-mail on 29.5.2020 but got no response

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f ~/code/nixpkgs/ geekbench
[4 built, 1 copied (103.1 MiB), 15.9 MiB DL]

[davidak@gaming:~/code/nixpkgs]$ geekbench5 --compute opencl
Geekbench 5.2.3 Tryout : https://www.geekbench.c
...
  Running Gathering system information
System Information
  Operating System              Linux 5.7.10 x86_64
  Model                         Gigabyte Technology Co., Ltd. Z390 UD
  Motherboard                   Gigabyte Technology Co., Ltd. Z390 UD
  BIOS                          American Megatrends Inc. F6

Processor Information
  Name                          Intel Core i9-9900K
  Topology                      1 Processor, 8 Cores, 16 Threads
  Identifier                    GenuineIntel Family 6 Model 158 Stepping 12
  Base Frequency                5.00 GHz
  L1 Instruction Cache          32.0 KB x 8
  L1 Data Cache                 32.0 KB x 8
  L2 Cache                      256 KB x 8
  L3 Cache                      16.0 MB

Memory Information
  Size                          31.3 GB

OpenCL Information
  Platform Vendor               Mesa
  Platform Name                 Clover
  Device Vendor                 AMD
  Device Name                   AMD Radeon (TM) RX 480 Graphics (POLARIS10, DRM 3.37.0, 5.7.10, LLVM 9.0.1)
  Device Driver Version         19.3 .3
  Maximum Frequency             1.31 GHz
  Compute Units                 36
  Device Memory                 8.00 GB


OpenCL
  Running Sobel
  Running Canny
  Running Stereo Matching
  Running Histogram Equalization
[0809/035223:ERROR:src/halogen/cl/program.cpp(36)] input.cl:168:17: error: passing '__write_only image2d_t' to parameter of incompatible type '__read_only image2d_t'
/nix/store/l81x3yfwahahhxmfk4wbg2ki025v451p-libclc-2019-06-09/include/clc/image/image.h:23:25: note: passing argument to parameter 'image' here
[0809/035223:ERROR:src/interface/console/consolemain.cpp(808)] Geekbench encountered an internal error and cannot continue. Please contact support@primatelabs.com for assistance.

Internal error message: clBuildProgram returned -11.
```

**To Reproduce**
Steps to reproduce the behavior:
1. `geekbench5 --compute opencl`

**Expected behavior**
complete the benchmark

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
cc maintainer @michalrus any idea?

**Metadata**
package from master e449d07a26787e3b373815e412981e107bd0d31c

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10, NixOS, 20.03.2668.7c85b915892 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2668.7c85b915892, nixos-hardware, nixos-unstable-20.09pre236419.a45f68ccac4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: geekbench
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94982
