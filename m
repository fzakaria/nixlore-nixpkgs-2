From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Sun, 06 Feb 2022 12:00:39 +0000
Message-ID: <136166.rc800169144@nixpkgs.nixlore.dev>
In-Reply-To: <136166.rc791245225@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev> <136166.rc791245225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#discussion_r800169144
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13765,8 +13765,21 @@ with pkgs;
> [...]
> +  pipewire =
> +    let
> +      # Break a dependency cycle
> +      customSDL2 = SDL2.override {
> +        pipewireSupport = false;
> +      };
> +    in callPackage ../development/libraries/pipewire {
> +      SDL2 = customSDL2;

Not quite sure how I'd go with it, seems like it does want SDL2 in `meson.build`, maybe I need to use some patches?
