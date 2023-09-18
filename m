From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Mon, 18 Sep 2023 12:23:46 +0000
Message-ID: <249259.c1723301257@nixpkgs.nixlore.dev>
In-Reply-To: <249259@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#issuecomment-1723301257
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge when I tried 

```nix
{
  changelog = "https://github.com/pytorch/pytorch/releases/tag/v${version}";
  # keep PyTorch in the description so the package can be found under that name on search.nixos.org
  description = "PyTorch: Tensors and Dynamic neural networks in Python with strong GPU acceleration";
  homepage = "https://pytorch.org/";
  license = licenses.bsd3;
  maintainers = with maintainers; [ teh thoughtpolice tscholak ]; # tscholak esp. for darwin-related builds
  platforms = with platforms; linux ++ lib.optionals (!cudaSupport && !rocmSupport) darwin;
  broken = builtins.any trivial.id [
    # CUDA and ROCm are mutually exclusive
    (cudaSupport && rocmSupport)
    # CUDA is only supported on Linux
    (cudaSupport && !stdenv.isLinux)
    # Only CUDA 11 is currently supported
    (cudaSupport && (cudaPackages.cudaMajorVersion != "11"))
    # MPI cudatoolkit does not match cudaPackages.cudatoolkit
    (MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit))
    # Magma cudaPackages does not match cudaPackages
    (cudaSupport && (magma.cudaPackages != cudaPackages))
  ];
}
```

and set changed `all-packages.nix` to

```nix
magma-cuda-static = magma-cuda.override {
  static = true;
  cudaPackages = cudaPackages_12;
};
```

the PyTorch derivation was correctly marked as broken. I'm not sure whether it's doing a deep comparison, but for me that's good enough for now.
