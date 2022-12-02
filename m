From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.3.9 -> 4.1.1
Date: Fri, 02 Dec 2022 01:10:55 +0000
Message-ID: <203869.rc1037700930@nixpkgs.nixlore.dev>
In-Reply-To: <203869.patch.9722f8221842@nixpkgs.nixlore.dev>
References: <203869@nixpkgs.nixlore.dev> <203869.patch.9722f8221842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203869#discussion_r1037700930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
> @@ -21,15 +49,26 @@ stdenv.mkDerivation rec {
> [...]
> -  ] ++ optional stdenv.isLinux glib;
> +  ]
> +  ++ (optional enableLibdaemon libdaemon)
> +  ++ (optional enableAlsa alsa-lib)
> +  ++ (optional enablePulse libpulseaudio)
> +  ++ (optional enablePipewire pipewire)
> +  ++ (optional enableJack libjack2)
> +  ++ (optional enableSoxr soxr)

```suggestion
  ++ optional enableLibdaemon libdaemon
  ++ optional enableAlsa alsa-lib
  ++ optional enablePulse libpulseaudio
  ++ optional enablePipewire pipewire
  ++ optional enableJack libjack2
  ++ optional enableSoxr soxr
```
We don't need these or the one below
