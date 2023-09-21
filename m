From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.pkgs.{torch,triton}: two copies of llvm in the closure
Date: Thu, 21 Sep 2023 21:08:38 +0000
Message-ID: <256571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256571
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

...one brought in by mlir, and one seemingly brought it directly. E.g. on my current system (paths included only to show they're different):

1. `python3-3.10.12-env → python3.10-triton-2.0.0 → rocm-llvm-mlir-5.4.4 → hip-amd-5.4.4 → rocm-opencl-runtime-5.4.4 → rocm-runtime-5.4.3 → rocm-llvm-clang-5.4.4 → rocm-llvm-llvm-5.4.4`
    - Path: `/nix/store/hg2nby9s72yc2lx2by4fn9smffnv0iyd-rocm-llvm-llvm-5.4.4`
    - Added Size: 1.43 GiB
2. `python3-3.10.12-env → python3.10-triton-2.0.0 → rocm-llvm-llvm-5.4.4`:
    - Path:  `/nix/store/j0vfk0ybphyv9398svhxz303x11aanpa-rocm-llvm-llvm-5.4.4`
    - Added Size: 1.47 GiB

![image](https://github.com/NixOS/nixpkgs/assets/9720532/32fc3d7f-44b9-4de7-be14-122d93cf4c69)

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256571
