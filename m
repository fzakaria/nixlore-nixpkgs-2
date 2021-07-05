From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: support wayland
Date: Mon, 05 Jul 2021 20:57:02 +0000
Message-ID: <129367.rc664124120@nixpkgs.nixlore.dev>
In-Reply-To: <129367.patch.1ead2ea79a71@nixpkgs.nixlore.dev>
References: <129367@nixpkgs.nixlore.dev> <129367.patch.1ead2ea79a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129367#discussion_r664124120
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -17,17 +19,29 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DCMAKE_C_FLAGS=-D_GLFW_EGL_LIBRARY='\"${lib.getLib libGL}/lib/libEGL.so.1\"'"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace src/wl_init.c \
> +        --replace "libxkbcommon.so.0" "${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0"
> +  '';
> +

Is this patch also useful/needed when not using wayland?
