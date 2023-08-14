From: "takac" <takac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Mon, 14 Aug 2023 20:42:56 +0000
Message-ID: <218394.rc1293951227@nixpkgs.nixlore.dev>
In-Reply-To: <218394.rc1118999714@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.rc1118999714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1293951227
X-GitHub-Login: takac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -7,6 +7,15 @@
> [...]
> +# build options
> +, withStreaming ? true
> +, withAudioBackend ? "rodio"
> +, withMediaControl ? true
> +, withLyrics ? false
> +, withImage ? false
> +, withNotify ? false
> +, withSixel ? false

I'm trying to build `spotify_player` on MacOS, I've had some challenges that this patch would help address.

Some features are not compatible with each other as stated above:
```
$ spotify_player -d
Running the application as a daemon on windows/macos with `media-control` feature enabled is not supported!
```
