From: "armeenm" <armeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Wed, 23 Mar 2022 20:06:47 +0000
Message-ID: <164333.rc833677946@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc833569936@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc833569936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r833677946
X-GitHub-Login: armeenm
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

As I mentioned at the end of that thread, `addOpenGLRunpath` doesn't fix the problem.
