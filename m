From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 17:17:23 +0000
Message-ID: <91674.rc553466587@nixpkgs.nixlore.dev>
In-Reply-To: <91674.rc553337790@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.rc553337790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553466587
X-GitHub-Login: kira-bruneau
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

I've seen other projects like wine mix `lib.optional` & `lib.optionals`, but I like the consistency of only using `lib.optionals`.
