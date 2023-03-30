From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for GameMode
Date: Thu, 30 Mar 2023 14:57:03 +0000
Message-ID: <223908.rc1153393921@nixpkgs.nixlore.dev>
In-Reply-To: <223908.patch.86361b5767e6@nixpkgs.nixlore.dev>
References: <223908@nixpkgs.nixlore.dev> <223908.patch.86361b5767e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223908#discussion_r1153393921
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -77,6 +79,7 @@ stdenv.mkDerivation rec {
>            libGL
>            glfw
>            openal
> +          gamemode.lib
>            stdenv.cc.cc.lib
>          ];

(can't use a suggestion because the brackets are required and go outside the changed hunk)
```nix
        lib.makeLibraryPath ([
          libX11
          libXext
          libXcursor
          libXrandr
          libXxf86vm
          libpulseaudio
          libGL
          glfw
          openal
          stdenv.cc.cc.lib
        ] ++ lib.optional enableGamemode gamemode.lib);
```
