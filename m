From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Sun, 20 Aug 2023 06:13:32 +0000
Message-ID: <218394.rc1299311251@nixpkgs.nixlore.dev>
In-Reply-To: <218394.patch.8e53e1bae7f3@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.patch.8e53e1bae7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1299311251
X-GitHub-Login: dit7ya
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

Let's update it to fit the convention of not using `with lib;` here.
