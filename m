From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Thu, 03 Aug 2023 12:39:18 +0000
Message-ID: <245789.rc1283144328@nixpkgs.nixlore.dev>
In-Reply-To: <245789.rc1276840121@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.rc1276840121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1283144328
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

I agree with @samuela that we should expect cuda libraries to dlopen() libcuda even without it being listed in the header. Minimizing the number of patching we do sounds nice, but I also agree we need to introduce automated gpu tests before we start with this kind of polishing.

Is my understanding correct that the primary motivation in this PR is to address build failures, and that these failures are caused by the hook attempting to patch executables with empty .interp field=statically linked executables?
