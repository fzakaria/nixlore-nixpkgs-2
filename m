From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudnn: 8.3.0 -> 8.3.2
Date: Sat, 19 Mar 2022 07:58:30 +0000
Message-ID: <164338.rc830454847@nixpkgs.nixlore.dev>
In-Reply-To: <164338.rc830322195@nixpkgs.nixlore.dev>
References: <164338@nixpkgs.nixlore.dev> <164338.rc830322195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164338#discussion_r830454847
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4589,21 +4589,27 @@ with pkgs;
> [...]
>      cudnn_8_3_cudatoolkit_11_4
>      cudnn_8_3_cudatoolkit_11_5
> +    cudnn_8_3_cudatoolkit_10
>      cudnn_8_3_cudatoolkit_11;
>  
> -  cudnn = cudnn_7_6_cudatoolkit_10;
> +  # TODO(samuela): This is old and should be upgraded to 8.3 at some point.
> +  cudnn = cudnn_7_6_cudatoolkit_10_1;

Ideally, yes. The issue is that cuDNN 7.6.5 doesn't actually support CUDA 10.2, the current `cudatoolkit` version. And I didn't want to upgrade cuDNN past 7.6.5 here in the interest of keeping this PR as small as possible. The solution is to upgrade `cudnn` to 8.3 which supports CUDA 10.2-11.5. (Looks like you're already on that, great!)

In the future, it think it would be nice to explore a solution like `cudatoolkit_11.withPackages` similar to `python3.withPackages`, but we have to move one step at a time to get the ball rolling.
