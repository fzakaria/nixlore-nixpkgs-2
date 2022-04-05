From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Tue, 05 Apr 2022 16:11:38 +0000
Message-ID: <167250.rc842998546@nixpkgs.nixlore.dev>
In-Reply-To: <167250.patch.565201d76962@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.patch.565201d76962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r842998546
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -60,6 +62,12 @@ stdenv.mkDerivation rec {
>      rm "$out"/lib/*.a
>    '';
>  
> +  # used to mark cudaSupport in python310Packages.mxnet as broken;
> +  # other attributes exposed for consistency
> +  passthru = {
> +    inherit cudaSupport cudnnSupport cudatoolkit cudnn;

CC @abbradar 

cmake fails to configure in python 3.10 when enabling cuda and python
