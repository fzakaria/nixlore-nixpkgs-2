From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Sun, 20 Aug 2023 21:33:55 +0000
Message-ID: <218394.rc1299438057@nixpkgs.nixlore.dev>
In-Reply-To: <218394.rc1299311251@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.rc1299311251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1299438057
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -30,31 +48,37 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    ++ lib.optionals withImage [ "image" ]
> +    ++ lib.optionals withLyrics [ "lyric-finder" ]
> +    ++ lib.optionals withDaemon [ "daemon" ]
> +    ++ lib.optionals withNotify [ "notify" ]
> +    ++ lib.optionals withStreaming [ "streaming" ]
> +    ++ lib.optionals withSixel [ "sixel" ];
>  
>    meta = with lib; {

This should be good now. I can also expand `with lib.maintainers` but that feels unnecessarily verbose.
