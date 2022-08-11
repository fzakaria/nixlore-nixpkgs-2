From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: unstable-2022-02-24 -> unstable-2022-08-01
Date: Thu, 11 Aug 2022 21:22:30 +0000
Message-ID: <184860.rc943950825@nixpkgs.nixlore.dev>
In-Reply-To: <184860.patch.2b0e7e5724a0@nixpkgs.nixlore.dev>
References: <184860@nixpkgs.nixlore.dev> <184860.patch.2b0e7e5724a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184860#discussion_r943950825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -52,33 +52,26 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    postPatch = ''
> -    patchShebangs --build scripts/*
> -    substituteInPlace Makefile \
> -      --replace '$(shell git rev-parse --show-toplevel)' "$PWD"
> -    substituteInPlace 'scripts/install.sh' \
> -      --replace '$(git rev-parse --show-toplevel)' "$PWD"
> +    patchShebangs --build install.sh
> +    patchShebangs --build clean-old-theme.sh

```suggestion
    patchShebangs --build clean-old-theme.sh install.sh
```
