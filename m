From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Wed, 13 Apr 2022 20:25:16 +0000
Message-ID: <168380.c1098454877@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#issuecomment-1098454877
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also works:

```nix
  cudaJoined = symlinkJoin {
    name = "cuda-packages-unsplit";
    paths = with cudaPackages; [
      cuda_nvcc
      cuda_nvrtc
      cuda_cudart # cuda_runtime.h
      libcublas
    ];
    postBuild = ''
      ln -s $out/lib $out/lib64
    '';
  };
```

I'm now checking if it would work instead without `cuda_nvrtc` but with:

```nix
    postBuild = ''
      ln -s $out/nvvm/lib64 $out/lib64
    '';
```

...`$out/nvvm` comesfrom `cuda_nvcc` and it definitely should be a separate output/separate package


RE: target/host dirs

I do not yet understand what they are, but perhaps the same applies: being individual outputs they might better work with `symlinkJoin`
