From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa-demos: fix cross compilation
Date: Tue, 11 Apr 2023 15:41:18 +0000
Message-ID: <221723.rc1163009549@nixpkgs.nixlore.dev>
In-Reply-To: <221723.rc1162871362@nixpkgs.nixlore.dev>
References: <221723@nixpkgs.nixlore.dev> <221723.rc1162871362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221723#discussion_r1163009549
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mesa-demos/default.nix b/pkgs/tools/graphics/mesa-demos/default.nix
> @@ -25,7 +25,8 @@ stdenv.mkDerivation rec {
>      freeglut glew libX11 libXext libGL libGLU mesa wayland
>      wayland-protocols
>    ] ++ lib.optional (mesa ? osmesa) mesa.osmesa ;
> -  nativeBuildInputs = [ meson ninja pkg-config ];
> +  nativeBuildInputs = [ meson ninja pkg-config wayland  ];

Indeed the `wayland` package includes `wayland-scanner` (executable) in addition to `wayland-client` and `wayland-egl` (libs).
