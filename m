From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: libPath: add libgbm/libGL libraries
Date: Fri, 12 Nov 2021 12:27:47 +0000
Message-ID: <145439.rc748244963@nixpkgs.nixlore.dev>
In-Reply-To: <145439.rc748070938@nixpkgs.nixlore.dev>
References: <145439@nixpkgs.nixlore.dev> <145439.rc748070938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145439#discussion_r748244963
X-GitHub-Login: vcunat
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
> +    pkgs.wayland pkgs.mesa
> +  ] ++ (if useGLVND then [ pkgs.libglvnd ] else [ pkgs.libGL ]));

`libGL` provides building against GL libs, on any platform.  Right now, Linux ones use glvnd and Darwin ones do not.  (and other platforms might even be broken or something)
