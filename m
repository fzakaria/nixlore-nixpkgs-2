From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Tue, 09 May 2023 13:52:59 +0000
Message-ID: <230832.rc1188637715@nixpkgs.nixlore.dev>
In-Reply-To: <230832.patch.af171a550170@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.patch.af171a550170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1188637715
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

I don't a nested bubblewrap is a good solution here.

Also, if bwrap works here, why use buildFHSEnvChroot?
