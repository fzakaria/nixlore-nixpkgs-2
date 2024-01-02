From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add withWaylandGLFW override
Date: Tue, 02 Jan 2024 22:37:20 +0000
Message-ID: <259122.rc1439921336@nixpkgs.nixlore.dev>
In-Reply-To: <259122.rc1414735624@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev> <259122.rc1414735624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122#discussion_r1439921336
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -24,44 +28,73 @@
> [...]
>  
>    buildInputs = [
>      qtbase
>      qtsvg
>    ]
>    ++ lib.optional (lib.versionAtLeast qtbase.version "6" && stdenv.isLinux) qtwayland;
>  
> +  waylandPreExec = ''

I don't believe this is super needed, but it may be good practice to do. I've been seeing some users including this change in newer code/PRs.

To check my understanding, if `__structuredAttrs` is enabled, then `env.` must be used to export environment variables, but that shouldn't be needed in this case, since `waylandPreExec` is only used as a bash variable, not environment variable right? I cannot find any documentation on this.
