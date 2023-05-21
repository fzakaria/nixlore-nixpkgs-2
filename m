From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: add darwin support
Date: Sun, 21 May 2023 13:53:32 +0000
Message-ID: <232452.rc1199771029@nixpkgs.nixlore.dev>
In-Reply-To: <232452.rc1199757086@nixpkgs.nixlore.dev>
References: <232452@nixpkgs.nixlore.dev> <232452.rc1199757086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232452#discussion_r1199771029
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/squeezelite/default.nix b/pkgs/applications/audio/squeezelite/default.nix
> @@ -44,7 +53,10 @@ stdenv.mkDerivation {
>    };
>  
>    buildInputs = [ flac libmad libvorbis mpg123 ]
> -    ++ lib.singleton (if pulseSupport then libpulseaudio else alsa-lib)
> +    ++ optional pulseSupport libpulseaudio
> +    ++ optional alsaSupport alsa-lib
> +    ++ optional portaudioSupport portaudio
> +    ++ optionals stdenv.isDarwin [CoreVideo VideoDecodeAcceleration CoreAudio AudioToolbox AudioUnit Carbon]

Framework list lifted from upstream here: https://github.com/ralph-irving/squeezelite/blob/575b59398dd19945d2038474062240fc527407fb/Makefile.m1#L6
