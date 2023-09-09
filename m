From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-player: Fix darwin support
Date: Sat, 09 Sep 2023 08:52:10 +0000
Message-ID: <254160.rc1320518842@nixpkgs.nixlore.dev>
In-Reply-To: <254160.patch.cb0549a77360@nixpkgs.nixlore.dev>
References: <254160@nixpkgs.nixlore.dev> <254160.patch.cb0549a77360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254160#discussion_r1320518842
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -60,7 +60,7 @@ rustPlatform.buildRustPackage rec {
>      ++ lib.optionals withSixel [ libsixel ]
>      ++ lib.optionals (withAudioBackend == "alsa") [ alsa-lib ]
>      ++ lib.optionals (withAudioBackend == "pulseaudio") [ libpulseaudio ]
> -    ++ lib.optionals (withAudioBackend == "rodio") [ alsa-lib ]
> +    ++ lib.optionals (withAudioBackend == "rodio" && stdenv.isLinux) [ alsa-lib ]

It looks like the change should be made to `withAudioBackend? "rodio"` instead of here, so that `rodio` isn't set by default on darwin.
