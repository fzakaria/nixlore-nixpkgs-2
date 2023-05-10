From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 10:05:30 +0000
Message-ID: <230832.rc1189676681@nixpkgs.nixlore.dev>
In-Reply-To: <230832.rc1188637715@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.rc1188637715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1189676681
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -32,6 +55,10 @@ buildFHSEnv rec {
> [...]
>  
>    runScript = writeScript "${name}-wrapper" ''
> -    exec $@
> +    if [ -d /run/opengl-driver/etc/OpenCL/vendors ]; then
> +      exec ${bubblewrap}/bin/bwrap --dev-bind / / --bind /run/opengl-driver/etc/OpenCL/vendors $(realpath /etc/OpenCL)/vendors $@
> +    else
> +      exec $@
> +    fi

nice! I've only looked into manual and haven't seen these extra arguments (still pretty new to nix in general)

switched to `buildFHSEnv` now, everything seem to work fine

also doing a `--ro-bind-try /etc/OpenCL/vendors /etc/OpenCL/vendors` to address non-NixOS case.  
Assuming both `/etc/OpenCL/vendors` and  `/run/opengl-driver/etc/OpenCL/vendors/` won't ever be present on a system at the same time
