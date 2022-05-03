From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: enable opt-in parallel build_ext builds for setuptools
Date: Tue, 03 May 2022 19:19:23 +0000
Message-ID: <169761.c1116472269@nixpkgs.nixlore.dev>
In-Reply-To: <169761@nixpkgs.nixlore.dev>
References: <169761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169761#issuecomment-1116472269
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break xpra. See https://hydra.nixos.org/build/175365335/log. Excerpt:
> 
> ```
> [39/41] Cythonizing xpra/x11/bindings/ximage.pyx
> [41/41] Cythonizing xpra/x11/gtk3/gdk_display_source.pyx
> usage: nix_run_setup [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
>    or: nix_run_setup --help [cmd1 cmd2 ...]
>    or: nix_run_setup --help-commands
>    or: nix_run_setup cmd --help
> 
> error: option --with-vsock--parallel not recognized
> ```
> 
> I hope that the following change fixes that. I'm currently trying to recompile xpra and if it is sucessfull, I'll send a PR with the fix.
> 
> ```diff
> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> index 89a95e98219..c3a4ee7c1a6 100644
> --- a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> +++ b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> @@ -12,7 +12,7 @@ setuptoolsBuildPhase() {
>          args+="$setupPyGlobalFlags"
>      fi
>      if [ -n "$enableParallelBuilding" ]; then
> -        setupPyBuildFlags+="--parallel $NIX_BUILD_CORES"
> +        setupPyBuildFlags+=" --parallel $NIX_BUILD_CORES"
>      fi
>      if [ -n "$setupPyBuildFlags" ]; then
>          args+="build_ext $setupPyBuildFlags"
> ```

Already fixed in https://github.com/NixOS/nixpkgs/pull/170060.
