From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] egl-wayland: 1.1.4 -> 1.1.6, fix pkg-config file
Date: Mon, 22 Mar 2021 20:02:54 +0000
Message-ID: <111541.rc599036146@nixpkgs.nixlore.dev>
In-Reply-To: <111541.patch.8724137a2743@nixpkgs.nixlore.dev>
References: <111541@nixpkgs.nixlore.dev> <111541.patch.8724137a2743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111541#discussion_r599036146
X-GitHub-Login: fogti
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

I think it might be a good idea to simplify that to:
```suggestion
      --replace "=$dev/$dev" "=$dev" \
```
which would catch further regressions automatically.
