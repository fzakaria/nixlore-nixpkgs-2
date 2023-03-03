From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 15:39:02 +0000
Message-ID: <218265.rc1124631236@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1123973163@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1123973163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1124631236
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -30,7 +32,27 @@
>  }:
>  
>  let
> -  inherit (cudaPackages) cudatoolkit cudaFlags cudnn nccl;
> +  originalStdenv = stdenv;
> +in
> +let
> +  # Tensorflow looks at many toolchain-related variables which may diverge.

ahhh I see what you mean. hmm maybe we shouldn't reassign `stdenv` then, eg call it `stdenv'` or something?
