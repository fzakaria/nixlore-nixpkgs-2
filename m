From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-player: Fix darwin support
Date: Sat, 09 Sep 2023 12:36:38 +0000
Message-ID: <254160.rc1320556374@nixpkgs.nixlore.dev>
In-Reply-To: <254160.rc1320518842@nixpkgs.nixlore.dev>
References: <254160@nixpkgs.nixlore.dev> <254160.rc1320518842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254160#discussion_r1320556374
X-GitHub-Login: johnhamelink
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

@wegank I'm using rodio successfully in Darwin, so I don't think rodio should be excluded as an option. The other advantage of rodio in darwin is that there's no further dependency requirements on MacOS, since it uses coreaudio under the hood: https://github.com/RustAudio/cpal. So I do think it should remain the default for both platforms
