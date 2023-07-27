From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Thu, 27 Jul 2023 21:30:29 +0000
Message-ID: <245789.rc1276840121@nixpkgs.nixlore.dev>
In-Reply-To: <245789.patch.03e72e46cbbd@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.patch.03e72e46cbbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1276840121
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

The concern here is that -- IIRC -- we have previously encountered situations in which a library attempts to load `libcuda.so` (or others) but does not include it in DT_NEEDED. Not sure if there's a convenient resolution for that. 

I suppose it could be argued that manual intervention _should_ be required in those cases. But for whatever reason I don't think that's the approach that we've taken so far.

Perhaps @SomeoneSerge @ConnorBaker might have other thoughts?
