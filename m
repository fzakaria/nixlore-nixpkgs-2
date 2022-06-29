From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.2.1 -> 1.2.2
Date: Wed, 29 Jun 2022 15:14:53 +0000
Message-ID: <179574.rc910092305@nixpkgs.nixlore.dev>
In-Reply-To: <179574.rc909973740@nixpkgs.nixlore.dev>
References: <179574@nixpkgs.nixlore.dev> <179574.rc909973740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179574#discussion_r910092305
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwebp/default.nix b/pkgs/development/libraries/libwebp/default.nix
> @@ -14,55 +13,49 @@
> [...]
> -    ++ optional jpegSupport libjpeg
> -    ++ optional tiffSupport libtiff
> -    ++ optional gifSupport giflib;
> +    ++ lib.optionals openglSupport [ freeglut libGL libGLU ]
> +    ++ lib.optional pngSupport libpng
> +    ++ lib.optional jpegSupport libjpeg
> +    ++ lib.optional tiffSupport libtiff
> +    ++ lib.optional gifSupport giflib;

I guess that's just a preference - https://discourse.nixos.org/t/lib-optional-considered-harmful/7081

Also creates less diff noise when more dependencies are added later.
