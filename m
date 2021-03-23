From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] egl-wayland: 1.1.4 -> 1.1.6, fix pkg-config file
Date: Tue, 23 Mar 2021 07:19:05 +0000
Message-ID: <111541.rc599321594@nixpkgs.nixlore.dev>
In-Reply-To: <111541.rc599036146@nixpkgs.nixlore.dev>
References: <111541@nixpkgs.nixlore.dev> <111541.rc599036146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111541#discussion_r599321594
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/egl-wayland/default.nix b/pkgs/development/libraries/egl-wayland/default.nix
> @@ -69,6 +65,13 @@ in stdenv.mkDerivation rec {
>      wayland
>    ];
>  
> +  postFixup = ''
> +    # Doubled prefix in pc file after postbuild hook replaces includedir prefix variable with dev output path
> +    substituteInPlace $dev/lib/pkgconfig/wayland-eglstream.pc \
> +      --replace "includedir=$dev/$dev" "includedir=$dev" \

Good idea, added the change.
