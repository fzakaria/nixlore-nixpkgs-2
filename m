From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Thu, 03 Aug 2023 15:39:13 +0000
Message-ID: <245789.rc1283385846@nixpkgs.nixlore.dev>
In-Reply-To: <245789.rc1276840121@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.rc1276840121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1283385846
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
> @@ -1,14 +1,33 @@
> [...]
> +    return 1
> +  }
> +
> +  local openGLRunpathLibs=(${openGLRunpathLibs[*]-libcuda.so libnvidia-ml.so})
> +  local outputPaths=($(for o in $(getAllOutputNames); do echo "${!o}"; done))
> +  find "${outputPaths[@]}" -type f -executable -print0 | while IFS= read -rd "" f; do
> +    if isELF "$f"; then
> +      if containsAny "$(patchelf --print-needed "$f" 2>/dev/null || :)" "${openGLRunpathLibs[@]}"; then

> Dt_needed has an extra effect that a needed soname is loaded at the process startup (or at dlopen of the depending library). E.g. if nvidia-smi had libcuda.so as needed you couldn't run nvidia-smi -h on a system without the driver.

Ooh that's a good point I had not previously considered. I imagine that folks might eg maintain a shared cache with `cudaSupport = true` but then run the same software on non-GPU machines. 

> It'd be nice though to know in advance what an executable might try to load. E.g. if this info were included in the nvidia.s manifests...

I suppose we could modify the hook to patch a more specific set of libraries, something like `openGLHookPatchThese = [ "foo.so", "bar.so.*" ];`. That would be akin to the manual `addOpenGLRunpath` function, but could be made more ergonomic with globbing, DT_NEEDED detection, and so forth.
