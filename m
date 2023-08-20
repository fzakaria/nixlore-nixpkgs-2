From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Sun, 20 Aug 2023 21:26:48 +0000
Message-ID: <218394.rc1299437274@nixpkgs.nixlore.dev>
In-Reply-To: <218394.rc1299310765@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.rc1299310765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1299437274
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -4,12 +4,30 @@
> [...]
> +, withMediaControl ? true
> +, withLyrics ? true
> +, withImage ? true
> +, withNotify ? true
> +, withSixel ? true
>  }:
>  
> +assert lib.assertOneOf "withAudioBackend" withAudioBackend [ "" "alsa" "pulseaudio" "rodio" "portaudio" "jackaudio" "rodiojack" "sdl" "gstreamer" ];

there is no reason why not. One might want to just use it as a client for spotify connect. It builds and runs fine afaict
