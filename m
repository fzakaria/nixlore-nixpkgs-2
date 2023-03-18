From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Sat, 18 Mar 2023 07:23:40 +0000
Message-ID: <221775.c1474758593@nixpkgs.nixlore.dev>
In-Reply-To: <221775@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#issuecomment-1474758593
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flake for easy testing: https://github.com/illustris/lightgbm-gpu-minimal-test
Works on consumer GPUs:
```
[illustris@desktop:/dev/shm]$ nix run github:illustris/lightgbm-gpu-minimal-test
/nix/store/cd9xrgli17m69888dn1i8i30h1vrbw7m-python3-3.10.10-env/lib/python3.10/site-packages/lightgbm/engine.py:177: UserWarning: Found `num_iterations` in params. Will use it instead of argument
  _log_warning(f"Found `{alias}` in params. Will use it instead of argument")
[LightGBM] [Info] This is the GPU trainer!!
[LightGBM] [Info] Total Bins 36
[LightGBM] [Info] Number of data points in the train set: 50, number of used features: 2
[LightGBM] [Info] Using GPU Device: NVIDIA GeForce RTX 2080 Ti, Vendor: NVIDIA Corporation
[LightGBM] [Info] Compiling OpenCL Kernel with 64 bins...
[LightGBM] [Info] GPU programs have been built
[LightGBM] [Info] Size of histogram bin entry: 8
[LightGBM] [Info] 2 dense feature groups (0.00 MB) transferred to GPU in 0.037596 secs. 0 sparse feature groups
[LightGBM] [Info] Start training from score 0.600000
[LightGBM] [Warning] No further splits with positive gain, best gain: -inf
True
```

It did not work on an enterprise vGPU (A100-10C):
```
# nix run github:illustris/lightgbm-gpu-minimal-test
/nix/store/cd9xrgli17m69888dn1i8i30h1vrbw7m-python3-3.10.10-env/lib/python3.10/site-packages/lightgbm/engine.py:177: UserWarning: Found
`num_iterations` in params. Will use it instead of argument
  _log_warning(f"Found `{alias}` in params. Will use it instead of argument")
[LightGBM] [Info] This is the GPU trainer!!
[LightGBM] [Info] Total Bins 36
[LightGBM] [Info] Number of data points in the train set: 50, number of used features: 2
False
```

Further testing needed.

---

EDIT: Nevermind, hardware.opengl.enable=true needs to be set for `/run/opengl-driver/etc/OpenCL/vendors` to exist. Adding that to the server lets ocl-icd detect the GPU.

```
# nix run github:illustris/lightgbm-gpu-minimal-test
/nix/store/cd9xrgli17m69888dn1i8i30h1vrbw7m-python3-3.10.10-env/lib/python3.10/site-packages/lightgbm/engine.py:177: UserWarning: Found `num_iterations` in params. Will use it instead of argument
  _log_warning(f"Found `{alias}` in params. Will use it instead of argument")
[LightGBM] [Info] This is the GPU trainer!!
[LightGBM] [Info] Total Bins 36
[LightGBM] [Info] Number of data points in the train set: 50, number of used features: 2
[LightGBM] [Info] Using GPU Device: GRID A100-10C, Vendor: NVIDIA Corporation
[LightGBM] [Info] Compiling OpenCL Kernel with 64 bins...
[LightGBM] [Info] GPU programs have been built
[LightGBM] [Info] Size of histogram bin entry: 8
[LightGBM] [Info] 2 dense feature groups (0.00 MB) transferred to GPU in 0.001206 secs. 0 sparse feature groups
[LightGBM] [Info] Start training from score 0.560000
[LightGBM] [Warning] No further splits with positive gain, best gain: -inf
True
```
