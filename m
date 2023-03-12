From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allegro5: support darwin platform
Date: Sun, 12 Mar 2023 22:27:25 +0000
Message-ID: <220545.rc1133333468@nixpkgs.nixlore.dev>
In-Reply-To: <220545.patch.4587e3164bdd@nixpkgs.nixlore.dev>
References: <220545@nixpkgs.nixlore.dev> <220545.patch.4587e3164bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220545#discussion_r1133333468
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
> @@ -20,17 +20,19 @@ stdenv.mkDerivation rec {
> [...]
> -    libpulseaudio libpthreadstubs
> +    texinfo zlib libpng libvorbis openal libGLU libGL
> +    libjpeg flac enet libtheora freetype physfs libopus
> +    gtk3 pcre
> +  ] ++ lib.optionals stdenv.isLinux [
> +    libXext xorgproto libX11 libXpm libXt libXcursor alsa-lib
> +    libXxf86dga libXxf86misc libXxf86vm libXi libXfixes
> +    libXdmcp libpulseaudio libpthreadstubs

We should probably make these alphabetized one-line-per-package lists, works much better with diffs..
