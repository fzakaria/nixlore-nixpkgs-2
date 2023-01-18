From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] catppuccin-papirus-folders: init at unstable-2022-12-04
Date: Wed, 18 Jan 2023 15:36:11 +0000
Message-ID: <207211.rc1073700403@nixpkgs.nixlore.dev>
In-Reply-To: <207211.rc1073697179@nixpkgs.nixlore.dev>
References: <207211@nixpkgs.nixlore.dev> <207211.rc1073697179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207211#discussion_r1073700403
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-papirus-folders/default.nix b/pkgs/data/icons/catppuccin-papirus-folders/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/share/icons
> +      cp -r --no-preserve=mode ${papirus-icon-theme}/share/icons/Papirus* $out/share/icons
> +      cp -r src/* $out/share/icons/Papirus
> +      cp -r src/* $out/share/icons/Papirus-Dark

Good catch that it was missing Papirus-Dark though! That last push was just failing to build for me without removing this line, and it was printing errors like this:

```
catppuccin-papirus-folders-unstable> installing
catppuccin-papirus-folders-unstable> cp: cannot overwrite non-directory '/nix/store/crq0b2nv7skpi99lq33bjwc0n2y8fyzk-catppuccin-papirus-folders-unstable-2022-12-04/share/icons/Papirus-Dark/22x22/places' with directory 'src/22x22/places'
catppuccin-papirus-folders-unstable> cp: cannot overwrite non-directory '/nix/store/crq0b2nv7skpi99lq33bjwc0n2y8fyzk-catppuccin-papirus-folders-unstable-2022-12-04/share/icons/Papirus-Dark/24x24/places' with directory 'src/24x24/places'
catppuccin-papirus-folders-unstable> cp: cannot overwrite non-directory '/nix/store/crq0b2nv7skpi99lq33bjwc0n2y8fyzk-catppuccin-papirus-folders-unstable-2022-12-04/share/icons/Papirus-Dark/32x32' with directory 'src/32x32'
catppuccin-papirus-folders-unstable> cp: cannot overwrite non-directory '/nix/store/crq0b2nv7skpi99lq33bjwc0n2y8fyzk-catppuccin-papirus-folders-unstable-2022-12-04/share/icons/Papirus-Dark/48x48' with directory 'src/48x48'
catppuccin-papirus-folders-unstable> cp: cannot overwrite non-directory '/nix/store/crq0b2nv7skpi99lq33bjwc0n2y8fyzk-catppuccin-papirus-folders-unstable-2022-12-04/share/icons/Papirus-Dark/64x64' with directory 'src/64x64'
```
