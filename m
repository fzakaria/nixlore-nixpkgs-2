From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Mon, 14 Aug 2023 22:37:11 +0000
Message-ID: <218394.rc1294031907@nixpkgs.nixlore.dev>
In-Reply-To: <218394.rc1118999714@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.rc1118999714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1294031907
X-GitHub-Login: xyven1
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

Yeah, I don't know why the maintainer didn't merge the PR. PR now needs to be updated for all the new features of spotify_player, but other than that pretty much nothing has changed. 

Having reasonable defaults, or even setting everything as default does not affect the average consumer at all, it just allows others to override when necessary. Pretty basic feature of flakes, and is the standard for packages with compilation options. Potentially options could be disabled at runtime with spotify_player config (I'm not sure whether or not this is the case) and that's the reason why the maintainer is just stating that it should be compiled with all features? Even *if* that is true, people then have to deal with home-manager or something like that, and it also means that they have an inflated binary.
