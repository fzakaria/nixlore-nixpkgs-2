From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 13:50:09 +0000
Message-ID: <91674.rc553337790@nixpkgs.nixlore.dev>
In-Reply-To: <91674.patch.8deca0d42064@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.patch.8deca0d42064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553337790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
> @@ -1,30 +1,118 @@
> [...]
> +    ++ lib.optional alsaSupport alsaLib
> +    ++ lib.optionals dssiSupport [ dssi ladspaH ]
> +    ++ lib.optional jackSupport libjack2
> +    ++ lib.optional lashSupport lash
> +    ++ lib.optional portaudioSupport portaudio
> +    ++ lib.optionals (guiModule == "fltk") [ fltk13 libjpeg libXpm ]
> +    ++ lib.optionals (guiModule == "ntk") [ ntk cairo libXpm ]
> +    ++ lib.optionals (guiModule == "zest") [ libGL libX11 ];

```suggestion
  buildInputs = [ fftw liblo minixml zlib ]
    ++ lib.optionals alsaSupport [ alsaLib ]
    ++ lib.optionals dssiSupport [ dssi ladspaH ]
    ++ lib.optionals jackSupport [ libjack2 ]
    ++ lib.optionals lashSupport [ lash ]
    ++ lib.optionals portaudioSupport [ portaudio ]
    ++ lib.optionals (guiModule == "fltk") [ fltk13 libjpeg libXpm ]
    ++ lib.optionals (guiModule == "ntk") [ ntk cairo libXpm ]
    ++ lib.optionals (guiModule == "zest") [ libGL libX11 ];
```
