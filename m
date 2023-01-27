From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.3.1 -> 0.4
Date: Fri, 27 Jan 2023 12:39:21 +0000
Message-ID: <212600.rc1088916828@nixpkgs.nixlore.dev>
In-Reply-To: <212600.patch.f4f7c7d6401f@nixpkgs.nixlore.dev>
References: <212600@nixpkgs.nixlore.dev> <212600.patch.f4f7c7d6401f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212600#discussion_r1088916828
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -40,18 +47,16 @@ stdenv.mkDerivation rec {
> [...]
> +  outputs = [ "out" "man" ];
>  
> -  # Last line of config.mk enables XWayland
> -  prePatch = lib.optionalString enable-xwayland ''
> -    sed -i -e '$ s|^#||' config.mk
> -  '';
> +  # Allow users to set their own list of patches
> +  patches = extraPatches ++ [];

Why are we keeping this? We have `overrideAttrs`?
