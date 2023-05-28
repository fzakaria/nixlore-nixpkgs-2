From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flamp: init at 2.2.07
Date: Sun, 28 May 2023 16:10:10 +0000
Message-ID: <234613.rc1208587192@nixpkgs.nixlore.dev>
In-Reply-To: <234613.patch.43d042cea24c@nixpkgs.nixlore.dev>
References: <234613@nixpkgs.nixlore.dev> <234613.patch.43d042cea24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234613#discussion_r1208587192
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/flamp/default.nix b/pkgs/applications/radio/flamp/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    hamlib
> +    fltk13
> +    libjpeg
> +    libpng
> +    portaudio
> +    libsndfile
> +    libsamplerate
> +  ] ++ lib.optionals (stdenv.isLinux) [ libpulseaudio alsa-lib udev ];

```suggestion
  ] ++ lib.optionals stdenv.isLinux [ 
    libpulseaudio
    alsa-lib
    udev
  ];
```
