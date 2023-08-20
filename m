From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Sun, 20 Aug 2023 06:12:53 +0000
Message-ID: <218394.rc1299311181@nixpkgs.nixlore.dev>
In-Reply-To: <218394.patch.8e53e1bae7f3@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.patch.8e53e1bae7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1299311181
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -30,31 +48,37 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    alsa-lib
>      dbus
>      fontconfig
> -    libsixel
> -  ];
> +  ]
> +    ++ lib.optionals withSixel [ libsixel ]
> +    ++ lib.optionals (withAudioBackend == "alsa") [ alsa-lib ]

Probably can be merged with the `rodio` option.
