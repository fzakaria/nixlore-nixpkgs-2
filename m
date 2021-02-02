From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt{audio,midi}: refactor
Date: Tue, 02 Feb 2021 09:05:56 +0000
Message-ID: <111621.rc568432464@nixpkgs.nixlore.dev>
In-Reply-To: <111621.patch.6c22ff06548b@nixpkgs.nixlore.dev>
References: <111621@nixpkgs.nixlore.dev> <111621.patch.6c22ff06548b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111621#discussion_r568432464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/rtaudio/default.nix b/pkgs/development/libraries/audio/rtaudio/default.nix
> @@ -11,22 +28,30 @@ stdenv.mkDerivation rec {
> [...]
> -  enableParallelBuilding = true;
> +  nativeBuildInputs = [ cmake pkg-config ];
>  
> -  buildInputs = [ autoconf automake libtool libjack2 alsaLib pulseaudio rtmidi ];
> +  buildInputs = optional alsaSupport alsaLib
> +  ++ optional pulseaudioSupport libpulseaudio
> +  ++ optional jackSupport jack
> +  ++ optional coreaudioSupport CoreAudio;

```suggestion
  buildInputs = lib.optional alsaSupport alsaLib
  ++ lib.optional pulseaudioSupport libpulseaudio
  ++ lib.optional jackSupport jack
  ++ lib.optional coreaudioSupport CoreAudio;
```
