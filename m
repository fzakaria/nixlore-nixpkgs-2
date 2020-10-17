From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: enable LIBNSGIF and LIBJPEG backends
Date: Sat, 17 Oct 2020 14:18:43 +0000
Message-ID: <100821.rc506947884@nixpkgs.nixlore.dev>
In-Reply-To: <100821.patch.132052674773@nixpkgs.nixlore.dev>
References: <100821@nixpkgs.nixlore.dev> <100821.patch.132052674773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100821#discussion_r506947884
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -1,44 +1,40 @@
> [...]
> +    netsurf.libnsgif
>      pango
>      pkgconfig
>      wayland
> -    icu
>    ];
>  
> +  preBuild = ''

This file appears to `included` in the Makefile, so you should be able to simply use `makeFlags` to change these.
