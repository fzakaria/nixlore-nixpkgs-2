From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 15:44:25 +0000
Message-ID: <218265.rc1124638567@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1123973163@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1123973163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1124638567
X-GitHub-Login: SomeoneSerge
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

Maybe. The derivation was already using `stdenv` in several places, and although I modify most of  them any way, I didn't feel like changing the name. For one thing, someone might not notice that there's `stdenv'` and introduce the old `stdenv` where it doesn't belong. Idk
