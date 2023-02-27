From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Mon, 27 Feb 2023 16:58:06 +0000
Message-ID: <218394.rc1119026390@nixpkgs.nixlore.dev>
In-Reply-To: <218394.rc1118999714@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.rc1118999714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1119026390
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

I'm not sure all the features are compatible (sixel and image?) Also, I choose the default options to exactly match the default build options or the original repository. The default features ensure the greatest compatibility, as automatically building with the image feature may cause bugs in terminals without image rendering capability. That was my reasoning at least, not necessarily committed to it.
