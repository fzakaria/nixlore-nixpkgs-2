From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Sat, 04 Nov 2023 13:56:31 +0000
Message-ID: <244426.rc1382399485@nixpkgs.nixlore.dev>
In-Reply-To: <244426.rc1382390377@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev> <244426.rc1382390377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426#discussion_r1382399485
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -49,20 +52,30 @@ stdenv.mkDerivation rec {
> [...]
> +    "--run 'export LC_ALL=C'"
> +  ];
> +
>    postInstall = ''
> -    # needed because of SDL_LoadObject library loading code
> -    wrapProgram $out/bin/xr_3da \
> -      --prefix LD_LIBRARY_PATH : $out/lib
> +    wrapProgram $out/bin/xr_3da ${toString finalAttrs.makeWrapperArgs}

Will prolly just reduce this to Darwin-only wrapper to set `LC_ALL` for the locale issue. For my own unterstanding though, could you explain what you mean by that? Manage `makeWrapperArgs` fully in bash as an array instead of Nix?
