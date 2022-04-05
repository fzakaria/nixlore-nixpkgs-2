From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Tue, 05 Apr 2022 00:09:30 +0000
Message-ID: <167250.c1088139725@nixpkgs.nixlore.dev>
In-Reply-To: <167250@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#issuecomment-1088139725
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
34 packages updated:
colmap cudnn (10.2-cudnn-8.3.2 → 11.4-cudnn-8.3.2) cutensor (10.2-cutensor-1.3.1.3 → 11.4-cutensor-1.3.1.3) cudaPackages.cudatoolkit_11 (11.5.0 → 11.4
.2) ethminer ethminer forge gpu-burn-unstable gpu-screen-recorder gpu-screen-recorder-gtk gromacs gwe katago librealsense librealsense librealsense ma
gma nccl (2.7.8-1-cuda-10.2 → 2.7.8-1-cuda-11.4) nccl_cudatoolkit_11 (2.7.8-1-cuda-11.5 → 2.7.8-1-cuda-11.4) nvtop python3.10-cupy python3.10-jaxlib p
ython3.10-pycuda python3.10-pynvml python3.10-Theano python3.9-cupy python3.9-jaxlib python3.9-pycuda python3.9-pynvml python3.9-pytorch python3.9-ten
sorflow-gpu python3.9-Theano truecrack xpra
```
Failing:

- [x] `/nix/store/k7z28nmwa7q6azykhsmrciihwa1v0xxi-gpu-screen-recorder-1.0.0.drv`
  `<cuda.h>`
- [x] `/nix/store/6dnifwyqhx171v6xw9ysws1b5c9fgfkl-ethminer-0.19.0.drv`
   `> nvcc fatal   : Unsupported gpu architecture 'compute_30'`
- [x] `/nix/store/0xqz25b6ckli13xzz7gf2qlhycskvqi1-truecrack-3.6.drv`
  hardcodes `-gencode arch=compute_20,code=sm_20 -gencode arch=compute_30,code=sm_30 -gencode ar
ch=compute_35,code=sm_35`
- TBC
