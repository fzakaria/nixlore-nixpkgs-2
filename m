From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Tue, 10 Jan 2023 23:17:17 +0000
Message-ID: <208793.rc1066436074@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1065854422@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1065854422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1066436074
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -1,26 +1,42 @@
> [...]
> +      ++ (with pkgs.xorg; [ libX11 libXrender libXext ])
> +      ++ (with pkgsi686Linux; [ glibc xorg.libX11 xorg.libXrender xorg.libXext fontconfig.lib freetype zlib ])
> +    );
> +
> +  patchInstructions = ''
> +    ${lib.optionalString (os == "linux") ''
> +      # Auto patch all binaries
> +      autoPatchelf .

The same as https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1066435900
