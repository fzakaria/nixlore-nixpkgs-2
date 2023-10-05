From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 05 Oct 2023 08:43:52 +0000
Message-ID: <256324.rc1347033108@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1347033108
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn/extension.nix b/pkgs/development/cuda-modules/cudnn/extension.nix
> @@ -32,9 +35,16 @@ final: prev: let
>    # buildCuDnnPackage :: Release -> Derivation
>    buildCuDnnPackage = callPackage ./generic.nix {inherit useCudatoolkitRunfile;};
>  
> +  # cudnnReleaseAttrs :: ReleaseAttrs
> +  cudnnReleaseAttrs = builtins.import ./releases.nix;
> +
> +  # cudaRedistPlatform :: String
> +  cudaRedistPlatfrom = final.cudaPackages.redistArchToNixSystem.

```suggestion
  cudaRedistPlatform = final.cudaPackages.redistArchToNixSystem.
```
