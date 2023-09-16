From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] furnace: 0.6pre9 -> 0.6pre16
Date: Sat, 16 Sep 2023 17:25:39 +0000
Message-ID: <254979.rc1327988403@nixpkgs.nixlore.dev>
In-Reply-To: <254979.rc1327976325@nixpkgs.nixlore.dev>
References: <254979@nixpkgs.nixlore.dev> <254979.rc1327976325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254979#discussion_r1327988403
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -67,7 +75,12 @@ stdenv.mkDerivation rec {
>      "-DSYSTEM_RTMIDI=ON"
>      "-DSYSTEM_SDL2=ON"
>      "-DSYSTEM_ZLIB=ON"
> +    "-DSYSTEM_PORTAUDIO=ON"
>      "-DWITH_JACK=${if withJACK then "ON" else "OFF"}"
> +    "-DWITH_PORTAUDIO=ON"
> +    "-DWITH_RENDER_SDL=ON"
> +    "-DWITH_RENDER_OPENGL=ON"

From a quick look, might not be supported by upstream: https://github.com/tildearrow/furnace/blob/v0.6pre16/CMakeLists.txt#L70
