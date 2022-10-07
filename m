From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_kernelPackages.nvidia=5Fx11=5Fvulkan=5Fbeta:_515.49?= =?utf-8?q?.15_=E2=86=92_515.49.24?=
Date: Fri, 07 Oct 2022 19:30:13 +0000
Message-ID: <194972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194972
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- September 30th, 2022 - Windows 517.57, Linux 515.49.19
  - New:
    - VK_EXT_extended_dynamic_state3 support for the following dynamic states:
      - VK_DYNAMIC_STATE_DEPTH_CLAMP_ENABLE_EXT
      - VK_DYNAMIC_STATE_POLYGON_MODE_EXT
      - VK_DYNAMIC_STATE_LOGIC_OP_ENABLE_EXT
      - VK_DYNAMIC_STATE_COLOR_BLEND_ENABLE_EXT
      - VK_DYNAMIC_STATE_COLOR_BLEND_EQUATION_EXT
      - VK_DYNAMIC_STATE_COLOR_WRITE_MASK_EXT
      - VK_DYNAMIC_STATE_DEPTH_CLIP_ENABLE_EXT
      - VK_DYNAMIC_STATE_COLOR_BLEND_ADVANCED_EXT
      - VK_DYNAMIC_STATE_PROVOKING_VERTEX_MODE_EXT
      - VK_DYNAMIC_STATE_LINE_RASTERIZATION_MODE_EXT
      - VK_DYNAMIC_STATE_LINE_STIPPLE_ENABLE_EXT
    - Provisional Vulkan video extension updates:
      - VK_KHR_video_queue: 6 -> 7
      - Note: these changes are not backwards compatible with the old revisions so applications using the old revisions will need to be updated to continue working
  - Fixes:
    - Fixed regression with mesh shader queries
    - Updated OpEmitMeshTasksEXT to be interpreted as a terminator instruction

- September 27th, 2022 - Windows 517.55, Linux 515.49.18
  - New:
    - VK_EXT_mutable_descriptor_type
    - VK_EXT_depth_clamp_zero_one
    - Provisional Vulkan video extension updates:
      - VK_KHR_video_queue: 4 -> 6
      - VK_KHR_video_decode_queue: 4 -> 6
      - VK_KHR_video_encode_queue: 5 -> 7
      - VK_EXT_video_decode_h264: 5 -> 7
      - VK_EXT_video_decode_h265: 3 -> 5
      - VK_EXT_video_encode_h264: 7 -> 9
      - Note: these changes are not backwards compatible with the old revisions so applications using the old revisions will need to be updated to continue working
  - Fixes:
    - Fixed possible multi-threaded pipeline creation stall when VK_PIPELINE_CREATE_FAIL_ON_PIPELINE_COMPILE_REQUIRED_BIT is used
    - Fixed support for image load/store/atomics with linear images

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194972
base-commit: 637d01853e699487643ad96d802deae387000723
