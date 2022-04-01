From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Fri, 01 Apr 2022 08:26:25 +0000
Message-ID: <166784.rc840353396@nixpkgs.nixlore.dev>
In-Reply-To: <166784.patch.e51d84a97f60@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev> <166784.patch.e51d84a97f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#discussion_r840353396
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -5,6 +5,10 @@
>  , addOpenGLRunpath
>  }:
>  
> +assert cudnn.cudatoolkit == cudatoolkit;
> +assert cutensor.cudatoolkit == cudatoolkit;
> +assert nccl.cudatoolkit == cudatoolkit;

It was discovered [here](https://github.com/NixOS/nixpkgs/pull/166533#issuecomment-1084983987) that cupy was accidentally pulling in multiple cudatoolkit versions. These asserts should prevent that issue going forward.
