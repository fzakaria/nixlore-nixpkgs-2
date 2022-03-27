From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Sun, 27 Mar 2022 20:05:40 +0000
Message-ID: <158079.rc835955524@nixpkgs.nixlore.dev>
In-Reply-To: <158079.rc835806076@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.rc835806076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r835955524
X-GitHub-Login: jonringer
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

The legacy link will be retained. So it might be an exception
