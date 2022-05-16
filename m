From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: NixOS drun desktop entry paths fixed
Date: Mon, 16 May 2022 08:54:38 +0000
Message-ID: <92264.rc873482505@nixpkgs.nixlore.dev>
In-Reply-To: <92264.patch.87938f8a85b0@nixpkgs.nixlore.dev>
References: <92264@nixpkgs.nixlore.dev> <92264.patch.87938f8a85b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92264#discussion_r873482505
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -58,13 +59,18 @@ stdenv.mkDerivation rec {
>      which
>    ];
> 
> +  postInstall = ''
> +    wrapProgram $out/bin/rofi \
> +      --run 'export XDG_DATA_DIRS="$(sed "s| |/share:|g" < <(echo $NIX_PROFILES))/share:$XDG_DATA_DIRS"'

What do you expect to have in `$NIX_PROFILES` from inside the build sandbox ?
Will it work in all cases? (NixOS, non-NixOS, ...)
