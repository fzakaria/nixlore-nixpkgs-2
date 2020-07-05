From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: NixOS drun desktop entry paths fixed
Date: Sun, 05 Jul 2020 13:41:41 +0000
Message-ID: <92264.rc449878945@nixpkgs.nixlore.dev>
In-Reply-To: <92264.patch.87938f8a85b0@nixpkgs.nixlore.dev>
References: <92264@nixpkgs.nixlore.dev> <92264.patch.87938f8a85b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92264#discussion_r449878945
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -13,17 +14,29 @@ stdenv.mkDerivation rec {
>      sha256 = "1g1170zmh5v7slnm1sm2d08jgz6icikf8rm17apm1bjzzyw1lhk7";
>    };
>  
> +  patches = [ ./override_drun_search_dirs.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace config/config.c \
> +      --replace ".show_icons             = FALSE," ".show_icons             = TRUE,"

should be removed
