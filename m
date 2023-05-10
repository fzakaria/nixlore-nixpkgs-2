From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 07:54:52 +0000
Message-ID: <230832.rc1189499106@nixpkgs.nixlore.dev>
In-Reply-To: <230832.rc1188637715@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.rc1188637715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1189499106
X-GitHub-Login: Atemu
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

> bwrap here is only needed to bind OpenCL/vendors to the ones in running system.
>
> I just did not find another way to do it, since it cannot be done during build. Do you have suggestions?

    ln -s /run/opengl-driver/etc/OpenCL/vendors/ $out/etc/OpenCL/vendors

would have been my naive approach.

Since we construct the contents of /etc inside the FHSEnv anyways, I'd rather even just add a flag to buildFHSEnvBubblewrap for extra /etc/ entries which you could simply use rather than the runCommand hack.

Actually, that should be possible using `extraBwrapArgs` already; `--ro-bind /run/opengl-driver/etc/OpenCL/vendors/ /etc/OpenCL/vendors/` if I'm not mistaken.

> as for why `buildFHSEnv` does not work - i seem to have figured it out. the reason is that it has `--die-with-parent` option passed to bwrap

https://github.com/NixOS/nixpkgs/blob/011e1aa38339a24e4ecbd80411f72c0254dce7ec/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L26
