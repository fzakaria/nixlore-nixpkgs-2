From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Sat, 04 Nov 2023 13:10:20 +0000
Message-ID: <244426.rc1382390377@nixpkgs.nixlore.dev>
In-Reply-To: <244426.patch.362aba4b17a3@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev> <244426.patch.362aba4b17a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426#discussion_r1382390377
X-GitHub-Login: SuperSandro2000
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

This should probably be a bash array instead
