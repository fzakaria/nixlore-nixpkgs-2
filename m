From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 110 -> 115+unstable=2021-08-18
Date: Thu, 30 Sep 2021 14:59:11 +0000
Message-ID: <140043.rc719495825@nixpkgs.nixlore.dev>
In-Reply-To: <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
References: <140043@nixpkgs.nixlore.dev> <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140043#discussion_r719495825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/higan/default.nix b/pkgs/misc/emulators/higan/default.nix
> @@ -1,135 +1,158 @@
> [...]
> -                ++ optionals stdenv.isLinux [ alsa-lib udev libpulseaudio openal
> -                                              gtk2 gtksourceview libX11 libXv
> -                                              libGLU libGL ]
> -                ++ optionals stdenv.isDarwin [ Carbon Cocoa OpenGL OpenAL ];
> +    make compiler=c++ platform=linux openmp=true hiro=gtk3 build=accuracy \
> +         local=false cores="cv fc gb gba md ms msx ngp pce sfc sg ws" \
> +         -C higan-ui
> +    make compiler=c++ platform=linux openmp=true hiro=gtk3 -C icarus

Missing ``-j$NIX_BUILD_CORES``.
