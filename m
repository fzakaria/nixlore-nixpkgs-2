From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Fri, 24 Mar 2023 13:04:35 +0000
Message-ID: <217619.rc1147553918@nixpkgs.nixlore.dev>
In-Reply-To: <217619.rc1147522746@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev> <217619.rc1147522746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#discussion_r1147553918
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -1,46 +1,40 @@
> [...]
>    outputs = [ "out" "dev" ];
> 
>    nativeBuildInputs = [
> -    which
> -    addOpenGLRunpath
> +    autoAddOpenGLRunpathHook
> +    cuda_cccl #include <nv/target>
> +    cuda_cudart #include cuda_runtime.h

Yea, it's a bit more complicated than that and we're being pretty lousy with this only because we don't cross-compile cuda-related packages, we build on the same platform we build _for_

The `nativeBuildInputs` is for the binaries (usually the toolchain) you'd have to execute on your build machine.
The `buildInputs` are for binaries that are to be executed on the target machine, the one you deploy your build artifact at. E.g. if your build machine is x84_64, but you cross-compile for aarch64, you'll link an aarch64 version of `libcudart.so`

In practice, I suspect most of our cuda stuff is not cross-compatible at the moment, not least because of ambiguous string interpolations. But I also just don't know how cross in nixpkgs actually works
