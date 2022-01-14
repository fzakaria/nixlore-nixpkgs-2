From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Fri, 14 Jan 2022 15:17:04 +0000
Message-ID: <153932.rc784925371@nixpkgs.nixlore.dev>
In-Reply-To: <153932.patch.74f85d3714d5@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev> <153932.patch.74f85d3714d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#discussion_r784925371
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/default.nix b/pkgs/misc/emulators/wine/default.nix
> @@ -67,4 +69,13 @@ in if wineRelease == "staging" then
> [...]
> +  (if wineRelease == "wayland" then
> +    callPackage ./wayland.nix {
> +      wineWayland = wine-build wineBuild "wayland";
> +      inherit pulseaudioSupport vulkanSupport vkd3dSupport;
> +
> +      pkgArches = lib.optionals (wineBuild == "wine32" || wineBuild == "wineWow") [ pkgsi686Linux ] ++ lib.optionals (wineBuild == "wine64" || wineBuild == "wineWow") [ pkgs ];
> +    }
> +    else

This indirection here is indeed weird. I know you only followed what staging does, but I would probably just set a wayland support flag here instead and do all the work in `base.nix`. Then `packages.nix` will provide all this information for you.
