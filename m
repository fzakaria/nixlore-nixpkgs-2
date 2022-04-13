From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Wed, 13 Apr 2022 01:04:01 +0000
Message-ID: <168380.c1097444577@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#issuecomment-1097444577
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds `nvidia-thrust-cuda` successfully for me:
```nix
  cudaJoined = buildEnv {
    name = "cuda-packages-unsplit";
    paths = with cudaPackages; [
      cuda_cudart # cuda_runtime.h
      cuda_nvcc
      libcublas
      nsight_systems
    ];
    # We should prob do the nsight symlinkin' in the nsight_systems derivation
    postBuild = ''
      ln -s $out/lib $out/lib64
      ln -s $out/nsight-systems/2021.3.3/host-* $out
      ln -s $out/nsight-systems/2021.3.3/target-* $out
    '';
  };
```
It's kinda hard to play around with bc the build takes so long but I found that lib64 and at least one of the `host-*/target-*` directories were necessary. 

It may be that adding cuda_nvrtc would resolve this (if nvlink searches for so's in lib, lib64, host-*, target-* somehow?). I haven't tried that.
