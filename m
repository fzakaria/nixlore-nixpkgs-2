From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Fri, 28 Jul 2023 18:04:33 +0000
Message-ID: <245789.rc1277926418@nixpkgs.nixlore.dev>
In-Reply-To: <245789.rc1276840121@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.rc1276840121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1277926418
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

> The one "saving grace" we may be able to leverage is the fact that autoAddOpenGLRunpathHook is actually only used in about a dozen places, and most of them are in cudaPackages itself.

Indeed this is convenient. However the main challenge is that we don't (yet) have a great way to test for failures... the sneaky ones all occur at runtime and require a GPU, something that nixpkgs checkPhase isn't currently set up for. Solutions to this are being discussed in https://github.com/NixOS/nixpkgs/issues/225912.

For the scope of this PR, I propose we as @NixOS/cuda-maintainers establish a policy as to whether autoAddOpenGLRunpathHook should respect DT_NEEDED or not, and then we can proceed from there. Waiting on https://github.com/NixOS/nixpkgs/issues/225912 could take a while.
