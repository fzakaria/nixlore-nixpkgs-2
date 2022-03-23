From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Wed, 23 Mar 2022 18:51:21 +0000
Message-ID: <164333.rc833615773@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc833569936@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc833569936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r833615773
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -35,9 +35,27 @@
> [...]
> +, cudatoolkit ? null
>  }:
>  
>  let
> +  cudaDeps = [
> +    cudatoolkit
> +    cudatoolkit.lib
> +    (nvidia_x11.override { libsOnly = true; })

User-level derivations should not depend on kernel drivers like nvidia_x11.
