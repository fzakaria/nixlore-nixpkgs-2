From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Sat, 05 Aug 2023 11:44:32 +0000
Message-ID: <245789.rc1285030062@nixpkgs.nixlore.dev>
In-Reply-To: <245789.patch.03e72e46cbbd@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.patch.03e72e46cbbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1285030062
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
> @@ -1,14 +1,22 @@
> [...]
> -        addOpenGLRunpath $file
> -    done
> -}
> +autoAddOpenGLRunpathPhase() (
> +  local outputPaths=($(for o in $(getAllOutputNames); do echo "${!o}"; done))
> +  find "${outputPaths[@]}" -type f -executable -print0  | while IFS= read -rd "" f; do
> +    if isELF "$f"; then
> +      if patchelf --print-needed "$f" >/dev/null 2>&1; then

Is it the exit code that's significant here? Can we add a comment about how this works/what is the purpose of the test/what does the exit code mean?
