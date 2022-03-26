From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Sat, 26 Mar 2022 20:01:32 +0000
Message-ID: <158079.rc835806076@nixpkgs.nixlore.dev>
In-Reply-To: <158079@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r835806076
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
> @@ -172,15 +172,15 @@ in stdenv.mkDerivation rec {
>      # this could also be done with LIBGL_DRIVERS_PATH, but it would need to be
>      # set in the user session and for Xorg
>      then ''
> -      expr1='s:/opt/amdgpu/lib/x86_64-linux-gnu/dri\0:/run/opengl-driver/lib/dri\0\0\0\0\0\0\0\0\0\0\0:g'
> -      expr2='s:/usr/lib/x86_64-linux-gnu/dri[\0\:]:/run/opengl-driver/lib/dri\0\0\0\0:g'
> +      expr1='s:/opt/amdgpu/lib/x86_64-linux-gnu/dri\0:/run/hardware-drivers/lib/dri\0\0\0\0\0\0\0\0\0\0\0:g'

I'm pretty sure these changes will clobber the binary, the original code contains padding to match the length of the string and the new path is longer
