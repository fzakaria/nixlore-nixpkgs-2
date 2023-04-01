From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: proper FindCUDAToolkit.cmake support
Date: Sat, 01 Apr 2023 22:45:00 +0000
Message-ID: <224291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224291
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://gitlab.kitware.com/cmake/cmake/-/issues/24663
- Remove `symlinkJoin` from packages that support `CUDAToolkit`
- Proof of concept:
  - We need setup-hooks that would populate `CUDAToolkit_ROOT` and `CUDAToolkit_INCLUDE_DIR` search paths: https://github.com/SomeoneSerge/nix-findcudatoolkit-cmake/blob/8cc915863e16433eee4ed3852c395734201f840f/use-cudatoolkit-root.nix#L19-L22
  - And we need to navigate our `cuda_nvcc` so that it knows where cudart lives (for cmake compiler checks that are performed before `FindCUDAToolkit.cmake`): https://github.com/SomeoneSerge/nix-findcudatoolkit-cmake/blob/8cc915863e16433eee4ed3852c395734201f840f/use-cudatoolkit-root.nix#L48

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224291
