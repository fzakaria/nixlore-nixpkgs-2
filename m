From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffe: use pre-CUDNN 8.x
Date: Tue, 21 Feb 2023 23:34:18 +0000
Message-ID: <217330.rc1113676344@nixpkgs.nixlore.dev>
In-Reply-To: <217330.patch.291db05669ce@nixpkgs.nixlore.dev>
References: <217330@nixpkgs.nixlore.dev> <217330.patch.291db05669ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217330#discussion_r1113676344
X-GitHub-Login: samuela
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

given this assert, is there any situation in which this package would work with cudnn 7.6.5 as is selected in the let statement above? 

why not just drop support for older cuda/cudnn versions for this package?
