From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Sun, 06 Feb 2022 17:19:08 +0000
Message-ID: <136166.rc800208984@nixpkgs.nixlore.dev>
In-Reply-To: <136166.rc791245225@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev> <136166.rc791245225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#discussion_r800208984
X-GitHub-Login: jansol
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

All the code that uses SDL2 in pipewire appears indeed to be some video examples. And there is an auto-option in meson_options.txt in pipewire so it gets disabled if SDL2 is not found at configuration time. Feel free to drop SDL2 from pipewire's build inputs as part of this PR.
