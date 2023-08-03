From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Thu, 03 Aug 2023 12:52:29 +0000
Message-ID: <245789.rc1283159672@nixpkgs.nixlore.dev>
In-Reply-To: <245789.rc1276840121@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.rc1276840121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1283159672
X-GitHub-Login: SomeoneSerge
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

RE: libcuda not in DT_NEEDED being a bug

Dt_needed has an extra effect that a needed soname is loaded at the process startup (or at dlopen of the depending library). E.g. if nvidia-smi had libcuda.so as needed you couldn't run `nvidia-smi -h` on a system without the driver.

It'd be nice though to know in advance what an executable might try to load. E.g. if this info were included in the nvidia.s manifests...
