From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 23 Oct 2023 22:24:01 +0000
Message-ID: <255998.rc1369322176@nixpkgs.nixlore.dev>
In-Reply-To: <255998.patch.b44bcba394c3@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.patch.b44bcba394c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1369322176
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -53,7 +53,16 @@ let
>      if cudaSupport then cudaPackages.backendStdenv
>      else if originalStdenv.isDarwin then llvmPackages_11.stdenv
>      else originalStdenv;
> -  inherit (cudaPackages) cudatoolkit cudnn nccl;
> +  inherit (cudaPackages) cudatoolkit nccl;
> +  # use compatible cuDNN (https://www.tensorflow.org/install/source#gpu)
> +  cudnn = cudaPackages.cudnn_8_6;

nit, not necessarily a blocker: i think it'd preferable to do something like
```
, cudnn ? cudaPackages.cudnn_8_6
```
in the arguments list instead. This would allow end-users to override if they so desire.

Also have we tested against `cudaPackages.cudnn`? What does that failure look like? Let's list the failure logs in a code comment if we can.
