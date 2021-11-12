From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: libPath: add libgbm/libGL libraries
Date: Fri, 12 Nov 2021 10:25:34 +0000
Message-ID: <145439.rc748138319@nixpkgs.nixlore.dev>
In-Reply-To: <145439.rc748070938@nixpkgs.nixlore.dev>
References: <145439@nixpkgs.nixlore.dev> <145439.rc748070938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145439#discussion_r748138319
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
> +    pkgs.wayland pkgs.mesa
> +  ] ++ (if useGLVND then [ pkgs.libglvnd ] else [ pkgs.libGL ]));

So libGL is for easier support both linux and darwin? I am confused.
