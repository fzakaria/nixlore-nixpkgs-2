From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Wed, 23 Mar 2022 01:26:57 +0000
Message-ID: <164333.rc832759092@nixpkgs.nixlore.dev>
In-Reply-To: <164333.patch.a581d4b3a09e@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.patch.a581d4b3a09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r832759092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -35,9 +35,25 @@
> [...]
> +, cudatoolkit ? null
>  }:
>  
>  let
> +  cudaDeps = [
> +    cudatoolkit
> +    cudatoolkit.lib
> +    (nvidia_x11.override { libsOnly = true; })

This should be done in top-level.
