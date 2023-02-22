From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffe: use pre-CUDNN 8.x
Date: Wed, 22 Feb 2023 01:27:05 +0000
Message-ID: <217330.rc1113732510@nixpkgs.nixlore.dev>
In-Reply-To: <217330.rc1113676344@nixpkgs.nixlore.dev>
References: <217330@nixpkgs.nixlore.dev> <217330.rc1113676344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217330#discussion_r1113732510
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
> @@ -21,11 +21,17 @@
> [...]
> +  cudnn = if lib.versionOlder cudatoolkit.version "10.1"
> +    then cudaPackages.cudnn
> +    else cudaPackages.cudnn_7_6_5;
>  in
>  
>  assert leveldbSupport -> (leveldb != null && snappy != null);
> -assert cudnnSupport -> cudaSupport;
> +assert cudnnSupport -> cudaSupport && lib.versionOlder cudnn.version "8.0";

You're right, the assert there is redundant, I'll remove it.

Per your second question, this package *only* works with older versions of CUDA/CUDNN. Since it won't work with CUDNN 8.x+, it can't run on Ampere or newer.
