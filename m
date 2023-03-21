From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.11.0 -> 1.12.4
Date: Tue, 21 Mar 2023 21:39:38 +0000
Message-ID: <218157.rc1144015534@nixpkgs.nixlore.dev>
In-Reply-To: <218157.patch.98df16e2417d@nixpkgs.nixlore.dev>
References: <218157@nixpkgs.nixlore.dev> <218157.patch.98df16e2417d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218157#discussion_r1144015534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
> @@ -29,22 +29,89 @@ final: prev: let
>        else throw "tensorrt-${tensorRTDefaultVersion} does not support your cuda version ${cudaVersion}"; };
>    in allBuilds // defaultBuild;
>  
> +  tarballURL =
> +  {fullVersion, fileVersionCuda, fileVersionCudnn ? null} :
> +  "TensorRT-${fullVersion}.Linux.x86_64-gnu.cuda-${fileVersionCuda}" + lib.optionalString (fileVersionCudnn != null) ".cudnn${fileVersionCudnn}" + ".tar.gz";

```suggestion
  tarballURL = { fullVersion, fileVersionCuda, fileVersionCudnn ? null }:
    "TensorRT-${fullVersion}.Linux.x86_64-gnu.cuda-${fileVersionCuda}"
    + lib.optionalString (fileVersionCudnn != null) ".cudnn${fileVersionCudnn}"
    + ".tar.gz";
```
