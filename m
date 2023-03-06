From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: Use torch-bin on darwin
Date: Mon, 06 Mar 2023 20:37:33 +0000
Message-ID: <219104.c1456940784@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1456940784
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks astonishingly wrong.
This was also to be expected since we use many untested build flags and don't run benchmarks.

Quick Linux numbers for reference (they're dirty as I'm running something else in parallel, but they're consistent):
```console
❯ nix-shell -p pianotrans --command "pianotrans cut_liszt.opus"
Queue: cut_liszt.opus
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/3airwlwxa3k06kaqh4nprjc9bpbzdzn1-python3.10-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cpu for inference.
Using CPU.
--------------------------------------------------------------------------------
Transcribe: cut_liszt.opus
Segment 0 / 3
Segment 1 / 3
Segment 2 / 3
Segment 3 / 3
Write out to cut_liszt.opus.mid
Transcribe time: 46.365 s
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
~/Unsorted via 🐍 v3.10.9 took 2m30s
❯ nix-shell -p '(pianotrans.override { python3 = python3.override { packageOverrides = self: super: { torch = super.torch-bin; }; }; })'  --command "pianotrans cut_liszt.opus"
Queue: cut_liszt.opus
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/j5rph7qic2cvd8xs5fgd65wb4xi4lryl-python3.10-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cuda for inference.
GPU number: 1
--------------------------------------------------------------------------------
Transcribe: cut_liszt.opus
Segment 0 / 3
Segment 1 / 3
Segment 2 / 3
Segment 3 / 3
Write out to cut_liszt.opus.mid
Transcribe time: 2.998 s
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
~/Unsorted via 🐍 v3.10.9 took 34s
❯ LD_PRELOAD=/nix/store/l0d6c6wa5sk4wx70x77k3d5clmny7sw6-cuda_cudart-11.7.60/lib/stubs/libcuda.so nix-shell -p '(pianotrans.override { python3 = python3.override { packageOverrides = self: super: { torch = super.torch-bin; }; }; })'  --command "pianotrans cut_liszt.opus"
Queue: cut_liszt.opus
/nix/store/bzdidgqd016h9ygqp44xvi2w10wx1dr4-python3.10-torch-1.13.1/lib/python3.10/site-packages/torch/cuda/__init__.py:88: UserWarning: CUDA initialization: Unexpected error from cudaGetDeviceCount(). Did you run some cuda functions before calling NumCudaDevices() that might have already set an error? Error 34: CUDA driver is a stub library (Triggered internally at ../c10/cuda/CUDAFunctions.cpp:109.)
  return torch._C._cuda_getDeviceCount() > 0
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/j5rph7qic2cvd8xs5fgd65wb4xi4lryl-python3.10-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cpu for inference.
Using CPU.
--------------------------------------------------------------------------------
Transcribe: cut_liszt.opus
Segment 0 / 3
Segment 1 / 3
Segment 2 / 3
Segment 3 / 3
Write out to cut_liszt.opus.mid
Transcribe time: 34.648 s
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
~/Unsorted via 🐍 v3.10.9 took 1m2s
```
