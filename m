From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa-demos: 8.4.0 -> 8.5.0
Date: Mon, 11 Jul 2022 19:37:26 +0000
Message-ID: <181090.rc918285917@nixpkgs.nixlore.dev>
In-Reply-To: <181090.patch.eda07a0e8f11@nixpkgs.nixlore.dev>
References: <181090@nixpkgs.nixlore.dev> <181090.patch.eda07a0e8f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181090#discussion_r918285917
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mesa-demos/default.nix b/pkgs/tools/graphics/mesa-demos/default.nix
> @@ -1,18 +1,22 @@
> [...]
> +    freeglut glew libX11 libXext libGL libGLU mesa mesa.osmesa wayland
> +    wayland-protocols
> +  ];
> +  nativeBuildInputs = [ meson ninja pkg-config ];
>  
> -  configureFlags = [ "--with-system-data-files" ];
> +  mesonFlags = [ "-Dwith-system-data-files=true" ];
>    enableParallelBuilding = true;

`enableParallelBuilding` could be removed as it’s the default for Meson.
