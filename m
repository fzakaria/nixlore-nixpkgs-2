From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init bsnes hd
Date: Thu, 22 Jul 2021 11:41:08 +0000
Message-ID: <130166.rc674719977@nixpkgs.nixlore.dev>
In-Reply-To: <130166.patch.5ffb7c850046@nixpkgs.nixlore.dev>
References: <130166@nixpkgs.nixlore.dev> <130166.patch.5ffb7c850046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130166#discussion_r674719977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/bsnes-hd/default.nix b/pkgs/misc/emulators/bsnes-hd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ++ optionals stdenv.isDarwin [ libicns ];
> +
> +  buildInputs = [ SDL2 libao ]
> +  ++ optionals stdenv.isLinux [ libX11 libXv
> +                                udev
> +                                gtk2 gtksourceview
> +                                alsa-lib openal libpulseaudio ]
> +  ++ optionals stdenv.isDarwin [ Cocoa OpenAL ];

```suggestion
  buildInputs = [ SDL2 libao ]
    ++ lib.optionals stdenv.isLinux [ libX11 libXv udev gtk2 gtksourceview alsa-lib openal libpulseaudio ]
    ++ lib.optionals stdenv.isDarwin [ Cocoa OpenAL ];
```
