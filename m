From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cava: add SDL2 library, Pipewire and OpenGL during build
Date: Fri, 25 Aug 2023 15:36:43 +0000
Message-ID: <249930.rc1305818900@nixpkgs.nixlore.dev>
In-Reply-To: <249930.patch.8a106b44eb47@nixpkgs.nixlore.dev>
References: <249930@nixpkgs.nixlore.dev> <249930.patch.8a106b44eb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249930#discussion_r1305818900
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
> @@ -27,7 +29,7 @@ stdenv.mkDerivation rec {
>      libpulseaudio
>      ncurses
>      iniparser
> -  ];
> +  ]++ lib.optionals withSDL2 [SDL2];

```suggestion
  ]++ lib.optional withSDL2 SDL2;
```
Doesn't matter much to me, maybe a committer has a stronger opinion on this.
