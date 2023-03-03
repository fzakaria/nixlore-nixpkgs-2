From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 02:42:54 +0000
Message-ID: <218265.rc1123973163@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123973163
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

```suggestion
  originalStdenv = stdenv;

  # Tensorflow looks at many toolchain-related variables which may diverge.
```

`let ... in let ... in` is redundant
