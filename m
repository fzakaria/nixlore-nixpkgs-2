From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Mon, 18 Sep 2023 12:18:24 +0000
Message-ID: <249259.c1723293305@nixpkgs.nixlore.dev>
In-Reply-To: <249259@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#issuecomment-1723293305
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this is disappointing: I wanted something that would allow us to keep the messages produced by our asserts without necessarily breaking evaluation of the derivation, but it appears that's what `broken` does.

Consider this:

```nix
{
  changelog = "https://github.com/pytorch/pytorch/releases/tag/v${version}";
  # keep PyTorch in the description so the package can be found under that name on search.nixos.org
  description = "PyTorch: Tensors and Dynamic neural networks in Python with strong GPU acceleration";
  homepage = "https://pytorch.org/";
  license = licenses.bsd3;
  maintainers = with maintainers; [ teh thoughtpolice tscholak ]; # tscholak esp. for darwin-related builds
  platforms = with platforms; linux ++ lib.optionals (!cudaSupport && !rocmSupport) darwin;
  broken =
    let
      # A better variant of trivial.warnIf which takes a boolean, prints a diagnostic if the boolean is true, and returns the boolean.
      # NOTE: A smarter person than I can figure out a way to use this as the predicate function instead of trivial.id.
      # Look at all those `warnIf`, just waiting to be factored out! Unfortuantely, I couldn't find an easy way to curry.
      # warnIf :: String -> Bool -> Bool
      warnIf = message: condition: trivial.warnIf condition message condition;
      # conditions :: AttrSet String Bool
      conditions = {
        "CUDA and ROCm are mutually exclusive" = cudaSupport && rocmSupport;
        "CUDA is only supported on Linux" = cudaSupport && !stdenv.isLinux;
        "Only CUDA 11 is currently supported" = cudaSupport && (cudaPackages.cudaMajorVersion != "11");
        "MPI cudatoolkit does not match cudaPackages.cudatoolkit" = MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit);
        "Magma cudaPackages does not match cudaPackages" = cudaSupport && (magma.cudaPackages != cudaPackages);
      };
      # checked :: List Bool
      checked = attrsets.mapAttrsToList warnIf conditions;
      # isBroken :: Bool
      isBroken = builtins.any trivial.id checked;
    in
    isBroken;
}
```

I thought it would print warnings stating what the problem is and mark the derivation as broken. It does not. All we see is the usual `broken` flavor text about how to get around a package being marked as broken.

I think it's due to the way `broken` is evaluated. Maybe at some point we (or Nixpkgs) can look into adding support for broken to be an attribute set of messages to conditions to check.

Anyway I'll drop the messages and commit shortly.
