From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-layer-shell: fix cross compilation
Date: Fri, 03 Feb 2023 22:01:00 +0000
Message-ID: <211502.rc1096323072@nixpkgs.nixlore.dev>
In-Reply-To: <211502.patch.bbe05792caa3@nixpkgs.nixlore.dev>
References: <211502@nixpkgs.nixlore.dev> <211502.patch.bbe05792caa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211502#discussion_r1096323072
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk-layer-shell/default.nix b/pkgs/development/libraries/gtk-layer-shell/default.nix
> @@ -35,11 +52,12 @@ stdenv.mkDerivation rec {
> [...]
>      vala
> +    wayland-scanner
>    ];
>  
>    buildInputs = [
> -    wayland
>      gtk3
> +    gtk-doc

https://github.com/wmww/gtk-layer-shell/blob/3073ff944ad19e8c3db5243bb9079f3fc54a23cb/doc/meson.build#L7 should be removed, then this wont be needed. `gnome.gtkdoc` already does its own checking
