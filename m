From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Fri, 31 Mar 2023 15:29:02 +0000
Message-ID: <217619.rc1154617332@nixpkgs.nixlore.dev>
In-Reply-To: <217619.patch.82086023d6b5@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev> <217619.patch.82086023d6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#discussion_r1154617332
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -1,46 +1,43 @@
> [...]
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [
> -    which
> -    addOpenGLRunpath
> +    autoAddOpenGLRunpathHook
>      cuda_nvcc
> +    which

What's it use which for again? Can we control it w/o which?
