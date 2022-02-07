From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Mon, 07 Feb 2022 08:45:32 +0000
Message-ID: <136166.rc800423955@nixpkgs.nixlore.dev>
In-Reply-To: <136166.rc791245689@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev> <136166.rc791245689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#discussion_r800423955
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13765,8 +13765,21 @@ with pkgs;
> [...]
> +      customSDL2 = SDL2.override {
> +        pipewireSupport = false;
> +      };
> +    in callPackage ../development/libraries/pipewire {
> +      SDL2 = customSDL2;
> +      ffmpeg = ffmpeg.override {
> +        SDL2 = customSDL2;
> +      };

ffmpeg requires SDL2 for ffplay, SDL2 requires pipewire for audio output, pipewire requires ffmpeg for libavcodec plugin
