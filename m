From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [proposal] split up `cudatoolkit` package into its constituent pieces
Date: Sat, 02 Apr 2022 23:09:12 +0000
Message-ID: <163704.c1086739688@nixpkgs.nixlore.dev>
In-Reply-To: <163704@nixpkgs.nixlore.dev>
References: <163704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1086739688
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What @FRidh describes in the second part of https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086667289
I understand it this way:

```nix
# all-packages.nix

# remove the old cudaPackages (old different semantics: the result contains different versions of cuda)
# remove cutensorPackages
# remove cudnnPackages
# new semantics: the result contains a single version of cuda, a single version of cudnn, a single version of cutensor, all mutually compatible
cudaPackages = callPackage .../cuda-packages.nix { cudaVersion = "11.4"; cudnnVersion = "8.3"; cutensorVersion = "1.3.1.3"; };
```

And either
```nix
# .../pytorch/default.nix

{ ...
, cudaPackages
}: buildPythonPackage {
  # ...
  nativeBuildInputs = [
    # ...
    cudaPackages.nvcc
  ];
  buildInputs = [
    # ...
    cudaPackages.cudatoolkit
    cudaPackages.cudnn
  ];
}

# .../overlay.nix
final: prev: {
  # change default cudaPackages and thus rebuild pkgs.pytorch
  cudaPackages = prev.cudaPackages.override { ... };
  # or just make a custom build of pytorch
  myPytorch = prev.pytorch.override { cudaPackages = ...; };
}
```

Or `.../pytorch/default.nix` stays unchanged and

```nix
# python-packages.nix

pytorch = callPackageWith (pkgs // pkgs.cudaPackages) .../pytorch/default.nix { };
```

...in the former case the pytorch derivation gets too many inputs (complexity), in the second the overlay user suffers a bit
