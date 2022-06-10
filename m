From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: optionally enable SDL2 frontend
Date: Fri, 10 Jun 2022 22:10:41 +0000
Message-ID: <177214.rc894918090@nixpkgs.nixlore.dev>
In-Reply-To: <177214.patch.5e8d7cb7569d@nixpkgs.nixlore.dev>
References: <177214@nixpkgs.nixlore.dev> <177214.patch.5e8d7cb7569d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177214#discussion_r894918090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -11,8 +15,15 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ ncurses5 ] ++ lib.optionals enableSdl2 [
> +    SDL2
> +    SDL2_image
> +    SDL2_sound
> +    SDL2_mixer
> +    SDL2_ttf
> +  ];
>    installFlags = [ "bindir=$(out)/bin" ];

```suggestion
  buildInputs = [ ncurses5 ]
  ++ lib.optionals enableSdl2 [
    SDL2
    SDL2_image
    SDL2_sound
    SDL2_mixer
    SDL2_ttf
  ];

  configureFlags = lib.optional enableSdl2 "--enable-sdl2";

  installFlags = [ "bindir=$(out)/bin" ];
```

lets use this opportunity to add some new line here.
