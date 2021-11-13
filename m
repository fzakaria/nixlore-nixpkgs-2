From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: libPath: add libgbm/libGL libraries
Date: Sat, 13 Nov 2021 12:45:53 +0000
Message-ID: <145439.rc748720359@nixpkgs.nixlore.dev>
In-Reply-To: <145439.patch.9093c70e2e04@nixpkgs.nixlore.dev>
References: <145439@nixpkgs.nixlore.dev> <145439.patch.9093c70e2e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145439#discussion_r748720359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -40,8 +40,11 @@ let
> [...]
>  
> -  libPathFor = pkgs: pkgs.lib.makeLibraryPath [ pkgs.libdrm pkgs.xorg.libXext pkgs.xorg.libX11
> -    pkgs.xorg.libXv pkgs.xorg.libXrandr pkgs.xorg.libxcb pkgs.zlib pkgs.stdenv.cc.cc pkgs.wayland ];
> +  libPathFor = pkgs: pkgs.lib.makeLibraryPath ([
> +    pkgs.libdrm pkgs.xorg.libXext pkgs.xorg.libX11
> +    pkgs.xorg.libXv pkgs.xorg.libXrandr pkgs.xorg.libxcb pkgs.zlib pkgs.stdenv.cc.cc
> +    pkgs.wayland pkgs.mesa pkgs.libGL
> +  ]);

Can we do a with pkgs here?
