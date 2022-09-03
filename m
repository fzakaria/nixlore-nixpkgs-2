From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-headless: init at 4.4.2
Date: Sat, 03 Sep 2022 19:26:49 +0000
Message-ID: <189585.rc962194122@nixpkgs.nixlore.dev>
In-Reply-To: <189585.patch.6e64701989fd@nixpkgs.nixlore.dev>
References: <189585@nixpkgs.nixlore.dev> <189585.patch.6e64701989fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189585#discussion_r962194122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -68,9 +70,19 @@ let
> [...]
> +  libva' = if headlessBuild then libva-headless else libva;
> +  x264' = if headlessBuild then x264-noffmpeg else x264;
> +  */
> +  libva' = libva;
> +  x264' = x264;
> +  openglSupport' = if headlessBuild then false else openglSupport;
> +  sdlSupport' = if headlessBuild then false else sdlSupport;
> +  pulseaudioSupport' = if headlessBuild then false else pulseaudioSupport;

Why don't we move this into the none prime options? Also on a headless server you can still require pulseaudio support like on a music streaming box that powers an audio setup.
