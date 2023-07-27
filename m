From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Thu, 27 Jul 2023 21:33:03 +0000
Message-ID: <245789.rc1276842055@nixpkgs.nixlore.dev>
In-Reply-To: <245789.rc1276840121@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.rc1276840121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1276842055
X-GitHub-Login: de11n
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

Yeah I suspected that would be the case. `autoPatchelf` is much stricter about this and requires that NEEDEDs be configured correctly for the auto-patching behavior. I think that's certainly the *ideal* place we should be, but it might be too painful to go there *right now*. I figured I'd put the ideal solution up first and we could walk our way back from there as needed.
