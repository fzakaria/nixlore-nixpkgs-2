From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-gfx: 4.6.6 -> 4.7.0
Date: Wed, 20 Oct 2021 11:59:07 +0000
Message-ID: <142259.rc732699369@nixpkgs.nixlore.dev>
In-Reply-To: <142259.rc732329337@nixpkgs.nixlore.dev>
References: <142259@nixpkgs.nixlore.dev> <142259.rc732329337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142259#discussion_r732699369
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
> @@ -1,65 +1,61 @@
> [...]
> +    libXcursor
> +    libXinerama
> +    libXrandr
> +    libXrender
> +    libjack2
>    ];
>  
>    unpackPhase = ''

`unpackCmd = "dpkg -x $src .":` will work if we also add `sourceRoot = ".";`, but it is not how it is meant to be used. `unpackCmd` is a [command](https://github.com/NixOS/nixpkgs/blob/21.11-pre/pkgs/stdenv/generic/setup.sh#L848) which is [called](https://github.com/NixOS/nixpkgs/blob/21.11-pre/pkgs/stdenv/generic/setup.sh#L880) by the default `unpackPhase` on each src to unpack the sources into a single directory, which [becomes](https://github.com/NixOS/nixpkgs/blob/21.11-pre/pkgs/stdenv/generic/setup.sh#L901) the `sourceRoot`. This is why `unpackCmd` operates on `$curSrc` and extracts the deb into a new subdirectory `source` (which is conventional in Nixpkgs, for example `fetchgit` or `fetchFromGitHub` also produce `source`), and lets the default `unpackPhase` detect that the `sourceRoot` is `source`. `dpkg -x $src .` can be used in `unpackPhase`, but it should not be used in `unpackCmd`.
