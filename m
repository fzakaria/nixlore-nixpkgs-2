From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.3.1 -> 0.4
Date: Fri, 27 Jan 2023 12:43:50 +0000
Message-ID: <212600.rc1088920937@nixpkgs.nixlore.dev>
In-Reply-To: <212600.rc1088916828@nixpkgs.nixlore.dev>
References: <212600@nixpkgs.nixlore.dev> <212600.rc1088916828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212600#discussion_r1088920937
X-GitHub-Login: AndersonTorres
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

Backwards compatibility. I remember vaguely that we tried to remove the patches attribute and it caused some overreactions...
