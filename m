From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Tue, 11 Jul 2023 09:25:08 +0000
Message-ID: <242698.rc1259465864@nixpkgs.nixlore.dev>
In-Reply-To: <242698.rc1259297545@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.rc1259297545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1259465864
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -133,23 +131,20 @@ stdenv.mkDerivation rec {
> [...]
> -          libXrandr
> -          libXinerama
> -          libXcursor
> -          libXScrnSaver
>          ]}'
>      '';
>  
> +  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath ([ libX11 libXrandr libXinerama libXext libXcursor libXScrnSaver ])}";

I know `NIX_CFLAGS_COMPILE` was recently migrated treewide to `env.NIX_CFLAGS_COMPILE` for complex reasons: https://github.com/NixOS/nixpkgs/pull/217206

Not sure if the same was done for `NIX_LDFLAGS`, if `env.NIX_LDFLAGS` works then I'd prefer that.
