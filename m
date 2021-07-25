From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fldigi: 4.1.18 -> 4.1.19
Date: Sun, 25 Jul 2021 23:01:07 +0000
Message-ID: <131521.rc676214244@nixpkgs.nixlore.dev>
In-Reply-To: <131521.patch.4d2f142eb927@nixpkgs.nixlore.dev>
References: <131521@nixpkgs.nixlore.dev> <131521.patch.4d2f142eb927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131521#discussion_r676214244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/fldigi/default.nix b/pkgs/applications/radio/fldigi/default.nix
> @@ -1,23 +1,39 @@
> [...]
>    };
>  
> +  nativeBuildInputs = [ pkg-config ];
> +
>    buildInputs = [ libXinerama gettext hamlib fltk14 libjpeg libpng portaudio
> -                  libsndfile libsamplerate libpulseaudio pkg-config alsa-lib ];
> +                  libsndfile libsamplerate ]
> +    ++ lib.optional (stdenv.isLinux) [ libpulseaudio alsa-lib ];

```suggestion
    ++ lib.optionals (stdenv.isLinux) [ libpulseaudio alsa-lib ];
```
