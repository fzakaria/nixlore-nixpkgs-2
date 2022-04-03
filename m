From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sun, 03 Apr 2022 03:51:09 +0000
Message-ID: <166784.rc841155948@nixpkgs.nixlore.dev>
In-Reply-To: <166784.rc841154577@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev> <166784.rc841154577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#discussion_r841155948
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cutensor/generic.nix b/pkgs/development/libraries/science/math/cutensor/generic.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "https://developer.download.nvidia.com/compute/cutensor/${mostOfVersion}/local_installers/libcutensor-${stdenv.hostPlatform.parsed.kernel.name}-${stdenv.hostPlatform.parsed.cpu.name}-${version}.tar.gz";
> -    inherit sha256;
> +    inherit hash;

Iiuc hash is preferred to sha256 as it is more future proof, but I don't remember the reference for that
