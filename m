From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Tue, 11 Jul 2023 09:29:35 +0000
Message-ID: <242698.rc1259471169@nixpkgs.nixlore.dev>
In-Reply-To: <242698.rc1259297545@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.rc1259297545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1259471169
X-GitHub-Login: tobiasBora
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

Oh good to know, sorry I was not aware of this new policy.
