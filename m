From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Fri, 14 Jan 2022 15:13:40 +0000
Message-ID: <153932.rc784922474@nixpkgs.nixlore.dev>
In-Reply-To: <153932.patch.74f85d3714d5@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev> <153932.patch.74f85d3714d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#discussion_r784922474
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/wayland.nix b/pkgs/misc/emulators/wine/wayland.nix
> @@ -0,0 +1,30 @@
> [...]
> +    ++ (map (x: "${lib.getLib x}/share/wayland-protocols")
> +        (toBuildInputs pkgArches (pkgs: [ pkgs.wayland-protocols ])))
> +  ));
> +
> +  configureFlags = old.configureFlags
> +    ++ [ "--with-wayland" ]
> +    ++ lib.optionals vulkanSupport [ "--with-vulkan" ]
> +    ++ lib.optionals vkd3dSupport [ "--with-vkd3d" ];

These three overrides probably should just be moved to `base.nix` under a wayland feature flag. Then this file can be deleted.
