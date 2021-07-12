From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: support wayland
Date: Mon, 12 Jul 2021 13:47:00 +0000
Message-ID: <129367.rc667945303@nixpkgs.nixlore.dev>
In-Reply-To: <129367.rc664192124@nixpkgs.nixlore.dev>
References: <129367@nixpkgs.nixlore.dev> <129367.rc664192124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129367#discussion_r667945303
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -17,17 +19,29 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optional waylandSupport [
> +    "-DGLFW_USE_WAYLAND=ON"
> +    "-DCMAKE_C_FLAGS=-D_GLFW_EGL_LIBRARY='\"${lib.getLib libGL}/lib/libEGL.so.1\"'"
>    ];
>  
> +  postPatch = lib.optional waylandSupport ''
> +    substituteInPlace src/wl_init.c \
> +        --replace "libxkbcommon.so.0" "${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0"

That's not true. We use 2 spaces to indent nix code, but nix doesn't execute what is in those bash scripts, it feeds it to bash, so it's not nix code, it's bash code in a nix string.
I think the indentation used in code embedded in an other language is always debatable. In litterate programming, org-mode, jupyter, html/css/js, etc. the indentation isn't consistent across a file.
Nix generates files, so should we prioritize the indentation in the nix file or the generated file? With python for example, I don't think it will be happy with a generated file with 2 spaces for indentation in 4-spaces-indented code.

Anyways the indentation/formatting is inconsistent in this repo, so it shouldn't matter.
