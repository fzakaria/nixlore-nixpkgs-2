From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: darwin support
Date: Mon, 09 May 2022 13:38:27 +0000
Message-ID: <171993.rc868024210@nixpkgs.nixlore.dev>
In-Reply-To: <171993.patch.14d0c3f3a17f@nixpkgs.nixlore.dev>
References: <171993@nixpkgs.nixlore.dev> <171993.patch.14d0c3f3a17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171993#discussion_r868024210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/default.nix b/pkgs/applications/audio/csound/default.nix
> @@ -26,21 +30,32 @@ stdenv.mkDerivation rec {
> [...]
> +                ]
> +                ++ lib.optionals stdenv.isLinux
> +                  (builtins.filter (optional: optional != null)
> +                    [
> +                      alsa-lib libpulseaudio libjack2
> +                      liblo ladspa-sdk fluidsynth eigen
> +                      curl tcltk fltk
> +                    ]);

```suggestion
    ++ lib.optionals stdenv.isDarwin [
      Accelerate AudioUnit CoreAudio CoreMIDI
    ] ++ lib.optionals stdenv.isLinux (builtins.filter (optional: optional != null) [
      alsa-lib libpulseaudio libjack2
      liblo ladspa-sdk fluidsynth eigen
      curl tcltk fltk
    ]);
```
same here
